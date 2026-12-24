-- Tabla propia del soporte remoto, dentro de la misma base D1 de la tienda (sbc-tienda).
-- Se aplica en cada despliegue; no toca ni borra las tablas de la tienda.

CREATE TABLE IF NOT EXISTS soporte (
  id            TEXT PRIMARY KEY,
  codigo        TEXT NOT NULL,          -- 6 dígitos que ve el cliente en su TV
  sala          TEXT NOT NULL,          -- id del Durable Object que hace de puente
  codigo_id     TEXT,                   -- código de acceso de la tienda (tabla codigos)
  cliente       TEXT DEFAULT '',
  acceso        TEXT DEFAULT '',        -- código de acceso de la tienda (para reconocerlo)
  modelo        TEXT DEFAULT '',
  android       TEXT DEFAULT '',
  version       TEXT DEFAULT '',        -- versión de la tienda
  creado        TEXT,
  expira        TEXT,
  estado        TEXT DEFAULT 'esperando', -- esperando | conectado | terminado
  tecnico_desde TEXT,
  fin           TEXT,
  motivo        TEXT                    -- cliente | tecnico | tiempo | vencida | nueva
);
CREATE INDEX IF NOT EXISTS idx_soporte_codigo ON soporte(codigo, estado);
CREATE INDEX IF NOT EXISTS idx_soporte_acceso ON soporte(codigo_id, estado);
