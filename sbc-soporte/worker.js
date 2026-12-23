/**
 * Soporte remoto SBC (Cloudflare Worker + Durable Object + D1 de la tienda).
 *
 * El cliente pide ayuda desde la Tienda SBC → recibe un código de 6 dígitos → el técnico entra
 * con ese código (desde el panel web o la app de técnico) → este Worker hace de puente en vivo.
 *
 * Es un servidor APARTE de la tienda (sbc-tienda): usa la misma base D1 solo para LEER los códigos
 * de acceso de los clientes (así sabe quién pide ayuda) y escribe únicamente en su propia tabla "soporte".
 *
 * Público:
 *   GET  /                          panel web del técnico
 *   GET  /v1/estado
 *   POST /v1/pedir  {token, dispositivo, modelo, android, version}  -> {codigo, ws, expira}
 *   GET  /v1/tv?sala=..&clave=..    WebSocket del TV Box
 * Técnico (Authorization: Bearer SOPORTE_KEY):
 *   GET  /v1/tecnico/solicitudes
 *   POST /v1/tecnico/entrar  {codigo}   -> {ws (con ticket de un solo uso, 60 s), cliente, modelo…}
 *   POST /v1/tecnico/cerrar  {codigo}
 *   GET  /v1/tecnico/ws?sala=..&ticket=..   WebSocket del técnico
 *
 * El protocolo de mensajes está en PROTOCOLO.md.
 */

import PANEL from './panel.html';

const VERSION = '1.0.0';
const ESPERA_MIN = 30;   // una solicitud sin técnico vence a los 30 minutos
const SESION_MIN = 60;   // una sesión con técnico dura como máximo 60 minutos
const TICKET_S = 60;

const CORS = {
  'Access-Control-Allow-Origin': '*',
  'Access-Control-Allow-Methods': 'GET, POST, OPTIONS',
  'Access-Control-Allow-Headers': 'Content-Type, Authorization',
  'Access-Control-Max-Age': '86400',
};

const json = (data, status = 200) =>
  new Response(JSON.stringify(data), { status, headers: { 'Content-Type': 'application/json; charset=utf-8', ...CORS } });
const error = (msg, status = 400) => json({ ok: false, error: msg }, status);

const ahora = () => new Date().toISOString();
const masMin = (min) => new Date(Date.now() + min * 60000).toISOString();
const hoyChile = () => new Date().toLocaleDateString('sv', { timeZone: 'America/Santiago' });
const aleatorio = (n) => [...crypto.getRandomValues(new Uint8Array(n))];
const hex = (n) => aleatorio(n).map((b) => b.toString(16).padStart(2, '0')).join('');
const seisDigitos = () => String(crypto.getRandomValues(new Uint32Array(1))[0] % 1000000).padStart(6, '0');
const corto = (v, n = 80) => String(v ?? '').slice(0, n);

async function cuerpo(req) {
  try { return await req.json(); } catch { return {}; }
}

/** Compara la clave sin filtrar cuánto coincide. */
function igual(a, b) {
  if (typeof a !== 'string' || typeof b !== 'string' || a.length !== b.length) return false;
  let d = 0;
  for (let i = 0; i < a.length; i++) d |= a.charCodeAt(i) ^ b.charCodeAt(i);
  return d === 0;
}

function esTecnico(req, env) {
  const a = req.headers.get('Authorization') || '';
  return !!env.SOPORTE_KEY && igual(a, 'Bearer ' + env.SOPORTE_KEY);
}

const sala = (env, id) => env.SALA.get(env.SALA.idFromString(id));
const llamarSala = (env, id, ruta, datos) =>
  sala(env, id).fetch('https://sala' + ruta, { method: 'POST', body: JSON.stringify(datos || {}) });

/** Base del Worker para armar las direcciones wss:// */
const baseWs = (url) => (url.protocol === 'http:' ? 'ws://' : 'wss://') + url.host;

// ---------- Cliente (TV Box) ----------

/** Lee el acceso del cliente en la base de la tienda (solo lectura). */
async function accesoCliente(env, token, disp) {
  if (!token) return { error: 'Tu tienda no tiene un acceso activo. Ingresa tu código en la tienda.', status: 401 };
  const r = await env.DB.prepare(
    'SELECT s.dispositivo AS sdisp, c.id, c.codigo, c.cliente, c.activo, c.vence FROM sesiones s JOIN codigos c ON c.id=s.codigo_id WHERE s.token=?'
  ).bind(token).first();
  if (!r) return { error: 'Tu acceso ya no es válido. Vuelve a ingresar tu código en la tienda.', status: 401 };
  if (disp && r.sdisp && r.sdisp !== disp) return { error: 'Este acceso pertenece a otro equipo.', status: 409 };
  if (!r.activo) return { error: 'Tu código fue desactivado. Escríbenos por WhatsApp.', status: 403 };
  // Un acceso vencido igual puede pedir soporte: justamente puede necesitar ayuda.
  return { fila: r };
}

async function pedir(req, env, url) {
  const b = await cuerpo(req);
  const v = await accesoCliente(env, corto(b.token, 100), corto(b.dispositivo));
  if (v.error) return error(v.error, v.status);
  const c = v.fila;
  const t = ahora();

  // Si este cliente ya tenía una solicitud abierta, se cierra (pidió de nuevo)
  const { results: abiertas } = await env.DB.prepare(
    "SELECT id, sala FROM soporte WHERE codigo_id=? AND estado!='terminado'"
  ).bind(c.id).all();
  for (const a of abiertas || []) {
    try { await llamarSala(env, a.sala, '/cerrar', { motivo: 'nueva' }); } catch {}
    await env.DB.prepare("UPDATE soporte SET estado='terminado', fin=?, motivo='nueva' WHERE id=?").bind(t, a.id).run();
  }

  // Código de 6 dígitos que no esté en uso
  let codigo = '';
  for (let i = 0; i < 20 && !codigo; i++) {
    const c6 = seisDigitos();
    const usado = await env.DB.prepare("SELECT 1 FROM soporte WHERE codigo=? AND estado!='terminado' AND expira>?").bind(c6, t).first();
    if (!usado) codigo = c6;
  }
  if (!codigo) return error('No se pudo crear la solicitud. Intenta de nuevo.', 503);

  const id = hex(6), clave = hex(16), expira = masMin(ESPERA_MIN);
  const salaId = env.SALA.newUniqueId().toString();
  await llamarSala(env, salaId, '/iniciar', { id, codigo, clave, expira });
  await env.DB.prepare(
    `INSERT INTO soporte(id,codigo,sala,codigo_id,cliente,acceso,modelo,android,version,creado,expira,estado)
     VALUES(?,?,?,?,?,?,?,?,?,?,?,'esperando')`
  ).bind(id, codigo, salaId, c.id, corto(c.cliente), corto(c.codigo, 12), corto(b.modelo), corto(b.android, 20),
    corto(b.version, 20), t, expira).run();

  return json({
    ok: true,
    codigo,
    expira,
    ws: `${baseWs(url)}/v1/tv?sala=${salaId}&clave=${clave}`,
  });
}

// ---------- Técnico ----------

async function solicitudes(env) {
  const t = ahora();
  // Las vencidas se marcan terminadas (por si la sala no alcanzó a avisar)
  await env.DB.prepare("UPDATE soporte SET estado='terminado', fin=?, motivo='vencida' WHERE estado!='terminado' AND expira<?")
    .bind(t, t).run();
  const { results: abiertas } = await env.DB.prepare(
    "SELECT codigo, cliente, acceso, modelo, android, version, creado, expira, estado, tecnico_desde FROM soporte WHERE estado!='terminado' ORDER BY creado DESC"
  ).all();
  const { results: recientes } = await env.DB.prepare(
    "SELECT codigo, cliente, acceso, modelo, android, creado, tecnico_desde, fin, motivo FROM soporte WHERE estado='terminado' ORDER BY creado DESC LIMIT 15"
  ).all();
  return json({ ok: true, ahora: t, hoy: hoyChile(), abiertas: abiertas || [], recientes: recientes || [] });
}

async function abierta(env, codigo) {
  const c6 = String(codigo || '').replace(/\D/g, '');
  if (c6.length !== 6) return null;
  return env.DB.prepare("SELECT * FROM soporte WHERE codigo=? AND estado!='terminado' AND expira>? ORDER BY creado DESC")
    .bind(c6, ahora()).first();
}

async function entrar(req, env, url) {
  const b = await cuerpo(req);
  const s = await abierta(env, b.codigo);
  if (!s) return error('No hay una solicitud activa con ese código. Pídele al cliente que lo revise en su TV.', 404);
  const ticket = hex(16);
  await llamarSala(env, s.sala, '/ticket', { ticket });
  return json({
    ok: true,
    codigo: s.codigo,
    cliente: s.cliente,
    acceso: s.acceso,
    modelo: s.modelo,
    android: s.android,
    version: s.version,
    ws: `${baseWs(url)}/v1/tecnico/ws?sala=${s.sala}&ticket=${ticket}`,
  });
}

async function cerrar(req, env) {
  const b = await cuerpo(req);
  const s = await abierta(env, b.codigo);
  if (!s) return json({ ok: true });
  await llamarSala(env, s.sala, '/cerrar', { motivo: 'tecnico' });
  return json({ ok: true });
}

function aSala(req, env, url, ruta) {
  if (req.headers.get('Upgrade') !== 'websocket') return error('Se esperaba un WebSocket', 426);
  const id = url.searchParams.get('sala') || '';
  if (!/^[0-9a-f]{64}$/.test(id)) return error('Sala no válida', 404);
  let stub;
  try { stub = sala(env, id); } catch { return error('Sala no válida', 404); } // id inventado
  const destino = new URL('https://sala' + ruta);
  destino.search = url.search;
  return stub.fetch(new Request(destino, req));
}

// ---------- Worker ----------

export default {
  async fetch(req, env) {
    if (req.method === 'OPTIONS') return new Response(null, { headers: CORS });
    const url = new URL(req.url);
    const p = url.pathname.replace(/\/+$/, '');
    try {
      if ((p === '' || p === '/panel') && req.method === 'GET')
        return new Response(PANEL, { headers: { 'Content-Type': 'text/html; charset=utf-8', 'Cache-Control': 'no-store' } });
      if (p === '/v1/estado') return json({ ok: true, servicio: 'Soporte SBC', version: VERSION, hoy: hoyChile() });
      if (p === '/v1/pedir' && req.method === 'POST') return await pedir(req, env, url);
      if (p === '/v1/tv') return await aSala(req, env, url, '/tv');

      if (p.startsWith('/v1/tecnico/')) {
        if (p === '/v1/tecnico/ws') return await aSala(req, env, url, '/tecnico'); // se valida con el ticket
        if (!esTecnico(req, env)) return error('Clave de técnico incorrecta', 401);
        if (p === '/v1/tecnico/solicitudes' && req.method === 'GET') return await solicitudes(env);
        if (p === '/v1/tecnico/entrar' && req.method === 'POST') return await entrar(req, env, url);
        if (p === '/v1/tecnico/cerrar' && req.method === 'POST') return await cerrar(req, env);
      }
      return error('No encontrado', 404);
    } catch (e) {
      return error('Error del servidor: ' + (e && e.message ? e.message : e), 500);
    }
  },
};

// ---------- Sala (Durable Object): una por solicitud ----------
//
// Usa la API de WebSockets con hibernación: si no pasa nada, Cloudflare la duerme y no cobra tiempo.
// Todo lo que debe sobrevivir se guarda en storage (no en variables).

export class Sala {
  constructor(state, env) {
    this.state = state;
    this.env = env;
  }

  async datos() {
    return (await this.state.storage.get('d')) || null;
  }

  /** Sockets abiertos con esa etiqueta ('tv' o 'tec'). */
  sockets(tag) {
    return this.state.getWebSockets(tag).filter((ws) => ws.readyState === 1);
  }

  enviar(tag, msg) {
    const txt = typeof msg === 'string' ? msg : JSON.stringify(msg);
    for (const ws of this.sockets(tag)) {
      try { ws.send(txt); } catch {}
    }
  }

  estado() {
    const tv = this.sockets('tv').length > 0, tec = this.sockets('tec').length > 0;
    this.enviar('tec', { t: 'estado', tv, tecnico: tec });
    this.enviar('tv', { t: 'tecnico', conectado: tec });
  }

  async fetch(req) {
    const url = new URL(req.url);
    const d = await this.datos();

    if (url.pathname === '/iniciar') {
      const b = await req.json();
      await this.state.storage.put('d', { id: b.id, codigo: b.codigo, clave: b.clave, expira: b.expira, tickets: {}, fin: '' });
      await this.state.storage.setAlarm(new Date(b.expira).getTime());
      return json({ ok: true });
    }
    if (!d || d.fin) return error('Esta solicitud ya terminó', 410);

    if (url.pathname === '/ticket') {
      const b = await req.json();
      const vigentes = {};
      for (const [k, v] of Object.entries(d.tickets || {})) if (v > Date.now()) vigentes[k] = v;
      vigentes[b.ticket] = Date.now() + TICKET_S * 1000;
      d.tickets = vigentes;
      await this.state.storage.put('d', d);
      return json({ ok: true });
    }

    if (url.pathname === '/cerrar') {
      const b = await req.json().catch(() => ({}));
      await this.terminar(b.motivo || 'tecnico');
      return json({ ok: true });
    }

    if (url.pathname === '/tv') {
      if (!igual(url.searchParams.get('clave') || '', d.clave)) return error('Clave de sala incorrecta', 403);
      // Si el TV se reconecta, el socket anterior se cierra
      for (const ws of this.sockets('tv')) try { ws.close(4000, 'reemplazado'); } catch {}
      const [cliente, servidor] = Object.values(new WebSocketPair());
      this.state.acceptWebSocket(servidor, ['tv']);
      servidor.send(JSON.stringify({ t: 'bienvenido', codigo: d.codigo, expira: d.expira }));
      this.estado();
      return new Response(null, { status: 101, webSocket: cliente });
    }

    if (url.pathname === '/tecnico') {
      const ticket = url.searchParams.get('ticket') || '';
      const vence = (d.tickets || {})[ticket];
      if (!vence || vence < Date.now()) return error('Ticket no válido o vencido. Vuelve a entrar.', 403);
      delete d.tickets[ticket]; // un solo uso
      // Un técnico a la vez: el anterior se desconecta
      for (const ws of this.sockets('tec')) try { ws.close(4000, 'reemplazado'); } catch {}
      // Primer ingreso del técnico: la sesión pasa a durar hasta SESION_MIN desde ahora
      if (!d.tecnico_desde) {
        d.tecnico_desde = ahora();
        d.expira = masMin(SESION_MIN);
        await this.state.storage.setAlarm(new Date(d.expira).getTime());
        try {
          await this.env.DB.prepare("UPDATE soporte SET estado='conectado', tecnico_desde=?, expira=? WHERE id=?")
            .bind(d.tecnico_desde, d.expira, d.id).run();
        } catch {}
      }
      await this.state.storage.put('d', d);
      const [cliente, servidor] = Object.values(new WebSocketPair());
      this.state.acceptWebSocket(servidor, ['tec']);
      servidor.send(JSON.stringify({ t: 'bienvenido', codigo: d.codigo, expira: d.expira }));
      this.estado();
      return new Response(null, { status: 101, webSocket: cliente });
    }

    return error('No encontrado', 404);
  }

  async webSocketMessage(ws, msg) {
    const tags = this.state.getTags(ws);
    const deTv = tags.includes('tv');
    if (typeof msg === 'string') {
      let m = null;
      try { m = JSON.parse(msg); } catch {}
      if (!m || typeof m.t !== 'string') return;
      if (m.t === 'ping') { try { ws.send('{"t":"pong"}'); } catch {} return; }
      if (m.t === 'fin') { await this.terminar(deTv ? 'cliente' : 'tecnico'); return; }
      this.enviar(deTv ? 'tec' : 'tv', msg);
    } else if (deTv) {
      // Imagen de la pantalla (JPEG): solo va del TV al técnico
      for (const s of this.sockets('tec')) try { s.send(msg); } catch {}
    }
  }

  async webSocketClose(ws) {
    try { ws.close(); } catch {}
    this.estado(); // avisa al otro lado (el TV puede reconectarse si se cortó internet)
  }

  async webSocketError(ws) {
    try { ws.close(); } catch {}
    this.estado();
  }

  async alarm() {
    await this.terminar('tiempo');
  }

  async terminar(motivo) {
    const d = await this.datos();
    if (!d || d.fin) return;
    d.fin = ahora();
    await this.state.storage.put('d', d);
    const aviso = JSON.stringify({ t: 'fin', motivo });
    for (const ws of this.state.getWebSockets()) {
      try { ws.send(aviso); ws.close(1000, 'fin'); } catch {}
    }
    try {
      await this.env.DB.prepare("UPDATE soporte SET estado='terminado', fin=?, motivo=? WHERE id=?").bind(d.fin, motivo, d.id).run();
    } catch {}
    try { await this.state.storage.deleteAlarm(); } catch {}
  }
}
