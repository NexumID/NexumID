// Servidor WebSocket local para probar el cliente de la tienda (SoporteWs.kt)
import { WebSocketServer } from 'ws';
const wss = new WebSocketServer({ port: 8787 });
wss.on('connection', (ws, req) => {
  if (!req.url.startsWith('/v1/tv?sala=')) return ws.close(1008, 'ruta');
  ws.send('{"t":"bienvenido"}');
  ws.on('pong', () => ws.send('pong-recibido'));
  ws.on('message', (data, binario) => {
    if (binario) return ws.send(data, { binary: true });
    const t = data.toString();
    if (t === 'ping-servidor') return ws.ping('hola');
    if (t === 'fragmentado') {
      ws.send('parte1', { fin: false }); ws.send('parte2', { fin: false }); ws.send('parte3', { fin: true });
      return;
    }
    if (t === 'cerrar') return ws.close(1000, 'fin');
    ws.send('eco:' + t);
  });
});
console.log('listo');
