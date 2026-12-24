/**
 * Servidor de la Tienda SBC (Cloudflare Worker + D1).
 *
 * Códigos de un solo uso: el primer equipo que activa un código se queda con él.
 * Otro equipo con el mismo código es rechazado. Desde el panel se puede "liberar"
 * el código (por ejemplo si el cliente cambia de TV Box).
 *
 * Público:
 *   GET  /v1/estado
 *   POST /v1/activar   {codigo, dispositivo, modelo, version}  -> {token, vence}
 *   POST /v1/sesion    {token, dispositivo, version}           -> {vence, dias}
 *   GET  /v1/descargar?token=..&url=..                         -> 302 al APK
 * Administración (Authorization: Bearer ADMIN_KEY):
 *   GET    /v1/admin/codigos
 *   POST   /v1/admin/codigos         {cantidad, cliente, nota, vence}
 *   POST   /v1/admin/importar        {codigos:[{codigo, cliente, nota, vence, activo, creado}]}
 *   PATCH  /v1/admin/codigos/:id     {activo?, vence?, cliente?, nota?, liberar?}
 *   DELETE /v1/admin/codigos/:id
 */

const VERSION = '1.0.0';
const ALF = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
const FALLOS_POR_HORA = 15;
// La descarga solo redirige a estos sitios (donde están los APK)
const HOSTS_APK = ['nexumid.cl', 'raw.githubusercontent.com', 'github.com', 'objects.githubusercontent.com'];

const CORS = {
  'Access-Control-Allow-Origin': '*',
  'Access-Control-Allow-Methods': 'GET, POST, PATCH, DELETE, OPTIONS',
  'Access-Control-Allow-Headers': 'Content-Type, Authorization',
  'Access-Control-Max-Age': '86400',
};

const json = (data, status = 200) =>
  new Response(JSON.stringify(data), { status, headers: { 'Content-Type': 'application/json; charset=utf-8', ...CORS } });
const error = (msg, status = 400) => json({ ok: false, error: msg }, status);

const ahora = () => new Date().toISOString();
const hoyChile = () => new Date().toLocaleDateString('sv', { timeZone: 'America/Santiago' });
const norm = (c) => String(c || '').toUpperCase().replace(/[^A-Z0-9]/g, '');
const aleatorio = (n) => [...crypto.getRandomValues(new Uint8Array(n))];
const hex = (n) => aleatorio(n).map((b) => b.toString(16).padStart(2, '0')).join('');
const nuevoCodigo = () => aleatorio(8).map((b) => ALF[b % 32]).join('');
const diasHasta = (f) => {
  if (!f) return null;
  const [y, m, d] = f.split('-').map(Number);
  const [hy, hm, hd] = hoyChile().split('-').map(Number);
  return Math.round((Date.UTC(y, m - 1, d) - Date.UTC(hy, hm - 1, hd)) / 86400000);
};
const formato = (c) => (c.length === 8 ? c.slice(0, 4) + '-' + c.slice(4) : c);

async function cuerpo(req) {
  try { return await req.json(); } catch { return {}; }
}

function esAdmin(req, env) {
  const a = req.headers.get('Authorization') || '';
  return env.ADMIN_KEY && a === 'Bearer ' + env.ADMIN_KEY;
}

async function frenado(env, ip) {
  const hora = ahora().slice(0, 13);
  const r = await env.DB.prepare('SELECT fallos FROM intentos WHERE ip=? AND hora=?').bind(ip, hora).first();
  return r && r.fallos >= FALLOS_POR_HORA;
}
async function sumarFallo(env, ip) {
  const hora = ahora().slice(0, 13);
  await env.DB.prepare(
    'INSERT INTO intentos(ip,hora,fallos) VALUES(?,?,1) ON CONFLICT(ip,hora) DO UPDATE SET fallos=fallos+1'
  ).bind(ip, hora).run();
}

/** Revisa que el código esté vigente. Devuelve un mensaje de error o null. */
function problema(c) {
  if (!c.activo) return 'Este código fue desactivado. Contacta a Smart Box Connect.';
  if (c.vence && c.vence < hoyChile()) {
    const [y, m, d] = c.vence.split('-');
    return `Tu acceso venció el ${d}-${m}-${y}. Pide la renovación a Smart Box Connect.`;
  }
  return null;
}

async function activar(req, env) {
  const ip = req.headers.get('CF-Connecting-IP') || 'x';
  if (await frenado(env, ip)) return error('Demasiados intentos. Espera una hora e intenta de nuevo.', 429);
  const b = await cuerpo(req);
  const codigo = norm(b.codigo), disp = String(b.dispositivo || '').slice(0, 80);
  if (codigo.length < 6 || !disp) return error('Faltan datos para activar.');

  const c = await env.DB.prepare('SELECT * FROM codigos WHERE codigo=?').bind(codigo).first();
  if (!c) { await sumarFallo(env, ip); return error('Código no válido. Revísalo e intenta de nuevo.', 404); }
  const p = problema(c);
  if (p) return error(p, 403);
  if (c.dispositivo && c.dispositivo !== disp) {
    await sumarFallo(env, ip);
    return error('Este código ya fue usado en otro equipo. Cada código sirve para un solo equipo.', 409);
  }

  const t = ahora(), token = hex(24);
  const stmts = [];
  if (!c.dispositivo) {
    stmts.push(env.DB.prepare('UPDATE codigos SET dispositivo=?, modelo=?, activado=?, visto=?, app_version=? WHERE id=?')
      .bind(disp, String(b.modelo || '').slice(0, 80), t, t, String(b.version || ''), c.id));
  }
  stmts.push(env.DB.prepare('DELETE FROM sesiones WHERE codigo_id=?').bind(c.id));
  stmts.push(env.DB.prepare('INSERT INTO sesiones(token,codigo_id,dispositivo,creado,visto) VALUES(?,?,?,?,?)').bind(token, c.id, disp, t, t));
  await env.DB.batch(stmts);
  return json({ ok: true, token, vence: c.vence || '', dias: diasHasta(c.vence) });
}

async function sesionValida(env, token, disp) {
  if (!token) return { error: 'Sesión no válida', status: 401 };
  const r = await env.DB.prepare(
    'SELECT s.token, s.dispositivo AS sdisp, c.* FROM sesiones s JOIN codigos c ON c.id=s.codigo_id WHERE s.token=?'
  ).bind(token).first();
  if (!r) return { error: 'Tu acceso ya no es válido. Ingresa tu código de nuevo.', status: 401 };
  if (disp && r.sdisp && r.sdisp !== disp) return { error: 'Este acceso pertenece a otro equipo.', status: 409 };
  const p = problema(r);
  if (p) return { error: p, status: 403 };
  return { fila: r };
}

async function sesion(req, env) {
  const b = await cuerpo(req);
  const v = await sesionValida(env, String(b.token || ''), String(b.dispositivo || ''));
  if (v.error) return error(v.error, v.status);
  const t = ahora();
  await env.DB.batch([
    env.DB.prepare('UPDATE sesiones SET visto=? WHERE token=?').bind(t, b.token),
    env.DB.prepare('UPDATE codigos SET visto=?, app_version=? WHERE id=?').bind(t, String(b.version || ''), v.fila.id),
  ]);
  return json({ ok: true, vence: v.fila.vence || '', dias: diasHasta(v.fila.vence), codigo: formato(v.fila.codigo) });
}

async function descargar(url, env) {
  const v = await sesionValida(env, url.searchParams.get('token') || '', '');
  if (v.error) return error(v.error, v.status);
  let destino;
  try { destino = new URL(url.searchParams.get('url') || ''); } catch { return error('Enlace no válido'); }
  if (destino.protocol !== 'https:' || !HOSTS_APK.includes(destino.hostname)) return error('Enlace no permitido', 403);
  return new Response(null, { status: 302, headers: { Location: destino.toString(), ...CORS } });
}

// ---------- Administración ----------

const LISTA = 'SELECT id, codigo, cliente, nota, vence, activo, creado, dispositivo, modelo, activado, visto, app_version FROM codigos ORDER BY creado DESC';
const fila = (c) => ({ ...c, codigo: formato(c.codigo), activo: !!c.activo, dias: diasHasta(c.vence) });

async function crear(req, env) {
  const b = await cuerpo(req);
  const n = Math.min(50, Math.max(1, parseInt(b.cantidad, 10) || 1));
  const vence = /^\d{4}-\d{2}-\d{2}$/.test(b.vence || '') ? b.vence : '';
  const t = ahora(), creados = [];
  let repetidos = 0;
  for (let i = 0; i < n; i++) {
    const id = hex(5), codigo = nuevoCodigo();
    const cliente = String(b.cliente || '').slice(0, 80) + (n > 1 ? ` #${i + 1}` : '');
    try {
      await env.DB.prepare('INSERT INTO codigos(id,codigo,cliente,nota,vence,activo,creado) VALUES(?,?,?,?,?,1,?)')
        .bind(id, codigo, cliente, String(b.nota || '').slice(0, 200), vence, t).run();
      creados.push(fila({ id, codigo, cliente, nota: b.nota || '', vence, activo: 1, creado: t }));
    } catch (e) { if (++repetidos > 20) throw e; i--; } // código repetido (muy raro): se genera otro
  }
  return json({ ok: true, codigos: creados });
}

async function importar(req, env) {
  const b = await cuerpo(req);
  const lista = Array.isArray(b.codigos) ? b.codigos.slice(0, 2000) : [];
  let n = 0;
  for (const x of lista) {
    const codigo = norm(x.codigo);
    if (codigo.length < 6) continue;
    const r = await env.DB.prepare(
      'INSERT OR IGNORE INTO codigos(id,codigo,cliente,nota,vence,activo,creado) VALUES(?,?,?,?,?,?,?)'
    ).bind(String(x.id || hex(5)), codigo, String(x.cliente || ''), String(x.nota || ''), String(x.vence || ''),
      x.activo === false ? 0 : 1, String(x.creado || ahora())).run();
    n += r.meta.changes || 0;
  }
  return json({ ok: true, importados: n });
}

async function editar(req, env, id) {
  const b = await cuerpo(req);
  const c = await env.DB.prepare('SELECT * FROM codigos WHERE id=?').bind(id).first();
  if (!c) return error('Código no encontrado', 404);
  const stmts = [];
  if (typeof b.activo === 'boolean') stmts.push(env.DB.prepare('UPDATE codigos SET activo=? WHERE id=?').bind(b.activo ? 1 : 0, id));
  if (typeof b.vence === 'string' && (b.vence === '' || /^\d{4}-\d{2}-\d{2}$/.test(b.vence)))
    stmts.push(env.DB.prepare('UPDATE codigos SET vence=? WHERE id=?').bind(b.vence, id));
  if (typeof b.cliente === 'string') stmts.push(env.DB.prepare('UPDATE codigos SET cliente=? WHERE id=?').bind(b.cliente.slice(0, 80), id));
  if (typeof b.nota === 'string') stmts.push(env.DB.prepare('UPDATE codigos SET nota=? WHERE id=?').bind(b.nota.slice(0, 200), id));
  if (b.liberar) {
    stmts.push(env.DB.prepare('UPDATE codigos SET dispositivo=NULL, modelo=NULL, activado=NULL WHERE id=?').bind(id));
    stmts.push(env.DB.prepare('DELETE FROM sesiones WHERE codigo_id=?').bind(id));
  }
  if (stmts.length) await env.DB.batch(stmts);
  const r = await env.DB.prepare(LISTA.replace('ORDER BY creado DESC', 'WHERE id=?')).bind(id).first();
  return json({ ok: true, codigo: fila(r) });
}

async function borrar(env, id) {
  await env.DB.batch([
    env.DB.prepare('DELETE FROM sesiones WHERE codigo_id=?').bind(id),
    env.DB.prepare('DELETE FROM codigos WHERE id=?').bind(id),
  ]);
  return json({ ok: true });
}

export default {
  async fetch(req, env) {
    if (req.method === 'OPTIONS') return new Response(null, { headers: CORS });
    const url = new URL(req.url);
    const p = url.pathname.replace(/\/+$/, '');
    try {
      if (p === '/v1/estado' || p === '') return json({ ok: true, servicio: 'Tienda SBC', version: VERSION, hoy: hoyChile() });
      if (p === '/v1/activar' && req.method === 'POST') return await activar(req, env);
      if (p === '/v1/sesion' && req.method === 'POST') return await sesion(req, env);
      if (p === '/v1/descargar' && req.method === 'GET') return await descargar(url, env);

      if (p.startsWith('/v1/admin/')) {
        if (!esAdmin(req, env)) return error('Clave de administración incorrecta', 401);
        if (p === '/v1/admin/codigos' && req.method === 'GET') {
          const { results } = await env.DB.prepare(LISTA).all();
          return json({ ok: true, hoy: hoyChile(), codigos: results.map(fila) });
        }
        if (p === '/v1/admin/codigos' && req.method === 'POST') return await crear(req, env);
        if (p === '/v1/admin/importar' && req.method === 'POST') return await importar(req, env);
        const m = p.match(/^\/v1\/admin\/codigos\/([a-f0-9]{4,20})$/);
        if (m && req.method === 'PATCH') return await editar(req, env, m[1]);
        if (m && req.method === 'DELETE') return await borrar(env, m[1]);
      }
      return error('No encontrado', 404);
    } catch (e) {
      return error('Error del servidor: ' + (e && e.message ? e.message : e), 500);
    }
  },
};
