/*
 * Navegador CL — script de privacidad.
 * Se ejecuta antes que el código de cada página. La app reemplaza
 * __SEED__, __LAT__, __LON__ y __ACC__ en cada sesión nueva.
 */
(() => {
  'use strict';
  if (window.__nclReady) return;
  Object.defineProperty(window, '__nclReady', { value: true });

  const SEED = __SEED__, LAT = __LAT__, LON = __LON__, ACC = __ACC__;
  const TZ = 'America/Santiago';
  const LANGS = ['es-CL', 'es', 'en-US', 'en'];

  // ---------- PRNG con semilla (mismo resultado dentro de la sesión) ----------
  const prng = (a) => () => {
    a |= 0; a = (a + 0x6D2B79F5) | 0;
    let t = Math.imul(a ^ (a >>> 15), 1 | a);
    t = (t + Math.imul(t ^ (t >>> 7), 61 | t)) ^ t;
    return ((t ^ (t >>> 14)) >>> 0) / 4294967296;
  };

  // ---------- Parches que parecen nativos ----------
  const nativeToString = Function.prototype.toString;
  const fakeSrc = new WeakMap();
  const toStringProxy = new Proxy(nativeToString, {
    apply(target, thisArg, args) {
      if (fakeSrc.has(thisArg)) return fakeSrc.get(thisArg);
      return Reflect.apply(target, thisArg, args);
    },
  });
  fakeSrc.set(toStringProxy, nativeToString.call(nativeToString));
  Function.prototype.toString = toStringProxy;

  function hook(obj, prop, factory) {
    const desc = obj && Object.getOwnPropertyDescriptor(obj, prop);
    if (!desc || typeof desc.value !== 'function') return;
    const fn = factory(desc.value);
    fakeSrc.set(fn, nativeToString.call(desc.value));
    Object.defineProperty(obj, prop, { ...desc, value: fn });
  }
  function getter(obj, prop, value) {
    const desc = obj && Object.getOwnPropertyDescriptor(obj, prop);
    if (!desc) return;
    const g = { [`get ${prop}`]() { return value; } }[`get ${prop}`];
    if (desc.get) fakeSrc.set(g, nativeToString.call(desc.get));
    Object.defineProperty(obj, prop, { get: g, configurable: true, enumerable: desc.enumerable });
  }

  // ======================= IDIOMA: Chile =======================
  getter(Navigator.prototype, 'language', LANGS[0]);
  getter(Navigator.prototype, 'languages', Object.freeze([...LANGS]));

  // ======================= Quitar la marca "Android WebView" =======================
  if (self.NavigatorUAData) {
    const P = NavigatorUAData.prototype;
    const fix = (list) => (list || []).map(b =>
      b.brand === 'Android WebView' ? { brand: 'Google Chrome', version: b.version } : b);
    const real = Object.getOwnPropertyDescriptor(P, 'brands');
    if (real && real.get) {
      const g = { 'get brands'() { return Object.freeze(fix(real.get.call(this))); } }['get brands'];
      fakeSrc.set(g, nativeToString.call(real.get));
      Object.defineProperty(P, 'brands', { get: g, configurable: true, enumerable: real.enumerable });
    }
    hook(P, 'getHighEntropyValues', orig => function getHighEntropyValues(hints) {
      return orig.call(this, hints).then(v => {
        if (v.brands) v.brands = fix(v.brands);
        if (v.fullVersionList) v.fullVersionList = fix(v.fullVersionList);
        return v;
      });
    });
  }

  // ======================= ZONA HORARIA: Santiago =======================
  // Solo actúa si el teléfono NO está ya en America/Santiago.
  const realTZ = new Intl.DateTimeFormat().resolvedOptions().timeZone;
  if (realTZ !== TZ) {
    const OrigDTF = Intl.DateTimeFormat;
    const withTZ = (opts) => Object.assign({ timeZone: TZ }, opts || {});
    const DTF = new Proxy(OrigDTF, {
      construct(t, [loc, opts]) { return new t(loc, withTZ(opts)); },
      apply(t, self_, [loc, opts]) { return t(loc, withTZ(opts)); },
    });
    fakeSrc.set(DTF, nativeToString.call(OrigDTF));
    Intl.DateTimeFormat = DTF;

    hook(Date.prototype, 'getTimezoneOffset', () => function getTimezoneOffset() {
      const local = new Date(this.toLocaleString('en-US', { timeZone: TZ }));
      const utc = new Date(this.toLocaleString('en-US', { timeZone: 'UTC' }));
      return Math.round((utc - local) / 60000);
    });
  }

  // ======================= GEOLOCALIZACIÓN: Santiago =======================
  if (self.Geolocation) {
    const pos = () => ({
      coords: {
        latitude: LAT, longitude: LON, accuracy: ACC,
        altitude: null, altitudeAccuracy: null, heading: null, speed: null,
      },
      timestamp: Date.now(),
    });
    const G = Geolocation.prototype;
    hook(G, 'getCurrentPosition', () => function getCurrentPosition(ok) {
      setTimeout(() => { if (typeof ok === 'function') ok(pos()); }, 120 + ACC);
    });
    hook(G, 'watchPosition', () => function watchPosition(ok) {
      setTimeout(() => { if (typeof ok === 'function') ok(pos()); }, 120 + ACC);
      return 1;
    });
    hook(G, 'clearWatch', () => function clearWatch() {});
  }

  // ======================= WEBRTC: bloqueado =======================
  // WebRTC usa UDP, que NO pasa por el proxy y revelaría tu IP real.
  for (const n of ['RTCPeerConnection', 'webkitRTCPeerConnection', 'RTCDataChannel',
                   'RTCSessionDescription', 'RTCIceCandidate']) {
    try { delete self[n]; } catch (e) { /* ignorar */ }
  }

  // ======================= CANVAS =======================
  function noise(data, salt) {
    const r = prng(SEED ^ salt);
    for (let i = 0; i < data.length; i += 4) {
      if (r() < 0.02) data[i + ((r() * 3) | 0)] ^= 1;
    }
  }
  const C2D = CanvasRenderingContext2D.prototype;
  const origGetImageData = C2D.getImageData;
  hook(C2D, 'getImageData', orig => function getImageData(...a) {
    const img = orig.apply(this, a);
    noise(img.data, img.width * 31 + img.height);
    return img;
  });
  function noisyCopy(canvas) {
    const c = document.createElement('canvas');
    c.width = canvas.width; c.height = canvas.height;
    const cx = c.getContext('2d');
    cx.drawImage(canvas, 0, 0);
    const img = origGetImageData.call(cx, 0, 0, c.width, c.height);
    noise(img.data, img.width * 31 + img.height);
    cx.putImageData(img, 0, 0);
    return c;
  }
  for (const m of ['toDataURL', 'toBlob']) {
    hook(HTMLCanvasElement.prototype, m, orig => ({
      [m](...a) {
        try { if (this.width && this.height) return orig.apply(noisyCopy(this), a); } catch (e) {}
        return orig.apply(this, a);
      },
    })[m]);
  }

  // ======================= WEBGL =======================
  for (const Ctx of [self.WebGLRenderingContext, self.WebGL2RenderingContext]) {
    if (!Ctx) continue;
    hook(Ctx.prototype, 'readPixels', orig => function readPixels(...a) {
      const res = orig.apply(this, a);
      const px = a[6];
      if (px && px.length) noise(px, px.length);
      return res;
    });
  }

  // ======================= AUDIO =======================
  if (self.AudioBuffer) {
    const touched = new WeakSet();
    hook(AudioBuffer.prototype, 'getChannelData', orig => function getChannelData(...a) {
      const data = orig.apply(this, a);
      if (!touched.has(data)) {
        touched.add(data);
        const r = prng(SEED ^ data.length);
        for (let i = 0; i < data.length; i += 100) data[i] += (r() - 0.5) * 1e-7;
      }
      return data;
    });
  }
  if (self.AnalyserNode) {
    hook(AnalyserNode.prototype, 'getFloatFrequencyData', orig => function getFloatFrequencyData(arr) {
      const res = orig.call(this, arr);
      const r = prng(SEED ^ arr.length);
      for (let i = 0; i < arr.length; i++) arr[i] += (r() - 0.5) * 0.1;
      return res;
    });
  }
})();
