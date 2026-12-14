-- Base D1 de la Tienda SBC (se aplica en cada despliegue; no borra datos)

CREATE TABLE IF NOT EXISTS codigos (
  id          TEXT PRIMARY KEY,
  codigo      TEXT UNIQUE NOT NULL,   -- normalizado: 8 letras/números sin guion
  cliente     TEXT DEFAULT '',
  nota        TEXT DEFAULT '',
  vence       TEXT DEFAULT '',        -- AAAA-MM-DD, vacío = sin vencimiento
  activo      INTEGER DEFAULT 1,
  creado      TEXT,
  dispositivo TEXT,                   -- equipo donde se activó (un solo uso)
  modelo      TEXT,
  activado    TEXT,
  visto       TEXT,                   -- última vez que la tienda revisó el acceso
  app_version TEXT
);

CREATE TABLE IF NOT EXISTS sesiones (
  token     TEXT PRIMARY KEY,
  codigo_id TEXT NOT NULL,
  dispositivo TEXT,
  creado    TEXT,
  visto     TEXT
);
CREATE INDEX IF NOT EXISTS idx_sesiones_codigo ON sesiones(codigo_id);

-- Freno a quien prueba códigos al azar
CREATE TABLE IF NOT EXISTS intentos (
  ip      TEXT NOT NULL,
  hora    TEXT NOT NULL,
  fallos  INTEGER DEFAULT 0,
  PRIMARY KEY (ip, hora)
);
