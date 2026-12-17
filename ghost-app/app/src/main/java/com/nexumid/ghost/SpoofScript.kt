package com.nexumid.ghost

import org.json.JSONArray
import org.json.JSONObject

/**
 * JavaScript que se inyecta ANTES de que cargue cualquier script del sitio
 * (en la página y en sus iframes) y reemplaza las señales de huella digital.
 */
object SpoofScript {

    fun build(p: DeviceProfile): String {
        val json = JSONObject().apply {
            put("userAgent", p.userAgent)
            put("model", p.model)
            put("platform", p.platform)
            put("uaPlatform", p.uaPlatform)
            put("platformVersion", p.platformVersion)
            put("mobile", p.mobile)
            put("arch", p.arch)
            put("bitness", p.bitness)
            put("touchPoints", p.touchPoints)
            put("availH", p.availH)
            put("chromeMajor", p.chromeMajor)
            put("chromeFull", p.chromeFull)
            put("screenW", p.screenW)
            put("screenH", p.screenH)
            put("dpr", p.dpr)
            put("cores", p.cores)
            put("memory", p.memory)
            put("languages", JSONArray(p.languages))
            put("gpuVendor", p.gpuVendor)
            put("gpuRenderer", p.gpuRenderer)
            put("canvasSeed", p.canvasSeed)
            put("audioSeed", p.audioSeed)
            put("battery", p.battery)
            put("charging", p.charging)
            put("lat", p.lat)
            put("lon", p.lon)
            put("accuracy", p.accuracy)
        }
        return TEMPLATE.replace("__PROFILE__", json.toString())
    }

    private val TEMPLATE = """
(function () {
  try {
    if (window.__nxg) return;
    Object.defineProperty(window, '__nxg', { value: true, enumerable: false });
    var P = __PROFILE__;

    // --- Que las funciones parchadas se vean "nativas" ---
    var nativeToString = Function.prototype.toString;
    var fakes = new WeakMap();
    var toStr = function toString() {
      if (fakes.has(this)) return fakes.get(this);
      return nativeToString.call(this);
    };
    fakes.set(toStr, 'function toString() { [native code] }');
    Function.prototype.toString = toStr;
    function mark(fn, name) { fakes.set(fn, 'function ' + name + '() { [native code] }'); return fn; }

    function getter(obj, prop, value) {
      try {
        var d = Object.getOwnPropertyDescriptor(obj, prop);
        var g = mark(function () { return value; }, 'get ' + prop);
        Object.defineProperty(obj, prop, {
          get: g, set: d ? d.set : undefined,
          configurable: true, enumerable: d ? d.enumerable : true
        });
      } catch (e) {}
    }

    function rng(seed) {
      var s = (seed >>> 0) || 1;
      return function () {
        s ^= s << 13; s >>>= 0; s ^= s >>> 17; s ^= s << 5; s >>>= 0;
        return s / 4294967296;
      };
    }

    // --- Navigator ---
    var N = Navigator.prototype;
    getter(N, 'userAgent', P.userAgent);
    getter(N, 'appVersion', P.userAgent.replace(/^Mozilla\//, ''));
    getter(N, 'platform', P.platform);
    getter(N, 'vendor', 'Google Inc.');
    getter(N, 'hardwareConcurrency', P.cores);
    getter(N, 'deviceMemory', P.memory);
    getter(N, 'language', P.languages[0]);
    getter(N, 'languages', Object.freeze(P.languages.slice()));
    getter(N, 'maxTouchPoints', P.touchPoints);
    getter(N, 'webdriver', false);

    // --- Client hints (aquí va el modelo real del teléfono) ---
    var brands = [
      { brand: 'Google Chrome', version: String(P.chromeMajor) },
      { brand: 'Chromium', version: String(P.chromeMajor) },
      { brand: 'Not_A Brand', version: '24' }
    ];
    if (window.NavigatorUAData) {
      var U = NavigatorUAData.prototype;
      getter(U, 'brands', Object.freeze(brands));
      getter(U, 'mobile', P.mobile);
      getter(U, 'platform', P.uaPlatform);
      var origHEV = U.getHighEntropyValues;
      U.getHighEntropyValues = mark(function (hints) {
        return origHEV.call(this, hints).then(function (r) {
          r.brands = brands; r.mobile = P.mobile; r.platform = P.uaPlatform;
          r.platformVersion = P.platformVersion;
          r.model = P.model;
          r.uaFullVersion = P.chromeFull;
          r.architecture = P.arch; r.bitness = P.bitness; r.wow64 = false;
          r.formFactors = [P.mobile ? 'Mobile' : (P.touchPoints > 0 ? 'Tablet' : 'Desktop')];
          r.fullVersionList = brands.map(function (b) {
            return { brand: b.brand, version: b.brand === 'Not_A Brand' ? '24.0.0.0' : P.chromeFull };
          });
          return r;
        });
      }, 'getHighEntropyValues');
      U.toJSON = mark(function () { return { brands: brands, mobile: P.mobile, platform: P.uaPlatform }; }, 'toJSON');
    }

    // --- Ubicación GPS falsa en Chile ---
    if (window.Geolocation) {
      var G = Geolocation.prototype;
      var makePos = function () {
        var c = {
          latitude: P.lat + (Math.random() - 0.5) * 0.00004,
          longitude: P.lon + (Math.random() - 0.5) * 0.00004,
          accuracy: Math.max(5, P.accuracy + (Math.random() - 0.5) * 6),
          altitude: null, altitudeAccuracy: null, heading: null, speed: null
        };
        c.toJSON = function () { return { latitude: c.latitude, longitude: c.longitude, accuracy: c.accuracy,
          altitude: null, altitudeAccuracy: null, heading: null, speed: null }; };
        var pos = { coords: c, timestamp: Date.now() };
        pos.toJSON = function () { return { coords: c.toJSON(), timestamp: pos.timestamp }; };
        return pos;
      };
      var watches = {}, wid = 0;
      G.getCurrentPosition = mark(function (ok) {
        if (typeof ok === 'function') setTimeout(function () { ok(makePos()); }, 300 + Math.random() * 900);
      }, 'getCurrentPosition');
      G.watchPosition = mark(function (ok) {
        var id = ++wid;
        if (typeof ok === 'function') {
          var tick = function () { if (watches[id]) ok(makePos()); };
          watches[id] = setInterval(tick, 5000 + Math.random() * 3000);
          setTimeout(tick, 400 + Math.random() * 800);
        }
        return id;
      }, 'watchPosition');
      G.clearWatch = mark(function (id) {
        if (watches[id]) { clearInterval(watches[id]); delete watches[id]; }
      }, 'clearWatch');
    }
    if (window.Permissions && Permissions.prototype.query) {
      var oQuery = Permissions.prototype.query;
      Permissions.prototype.query = mark(function (d) {
        if (d && d.name === 'geolocation') {
          return Promise.resolve({ name: 'geolocation', state: 'granted', onchange: null,
            addEventListener: function () {}, removeEventListener: function () {}, dispatchEvent: function () { return true; } });
        }
        return oQuery.apply(this, arguments);
      }, 'query');
    }

    // --- Pantalla ---
    var S = Screen.prototype;
    getter(S, 'width', P.screenW);
    getter(S, 'height', P.screenH);
    getter(S, 'availWidth', P.screenW);
    getter(S, 'availHeight', P.availH);
    getter(S, 'colorDepth', 24);
    getter(S, 'pixelDepth', 24);
    try {
      Object.defineProperty(window, 'devicePixelRatio', {
        get: mark(function () { return P.dpr; }, 'get devicePixelRatio'), configurable: true
      });
    } catch (e) {}

    // --- Batería ---
    if (N.getBattery) {
      var batt = {
        level: P.battery, charging: P.charging,
        chargingTime: P.charging ? 1800 : Infinity,
        dischargingTime: P.charging ? Infinity : 14400,
        onchargingchange: null, onlevelchange: null,
        onchargingtimechange: null, ondischargingtimechange: null,
        addEventListener: function () {}, removeEventListener: function () {}
      };
      N.getBattery = mark(function () { return Promise.resolve(batt); }, 'getBattery');
    }

    // --- Canvas: ruido mínimo e invisible, fijo para este dispositivo ---
    function noise(d) {
      var r = rng(P.canvasSeed);
      for (var i = 0; i < d.length; i += 4) {
        if (r() < 0.01) { var c = (i >> 2) % 3; d[i + c] = d[i + c] ^ 1; }
      }
    }
    var C = HTMLCanvasElement.prototype;
    var CR = CanvasRenderingContext2D.prototype;
    var oToDataURL = C.toDataURL, oToBlob = C.toBlob, oGID = CR.getImageData;

    function noisyCopy(cv) {
      var w = cv.width, h = cv.height;
      if (!w || !h || w * h > 4000000) return null;
      var t = document.createElement('canvas');
      t.width = w; t.height = h;
      var tc = t.getContext('2d');
      tc.drawImage(cv, 0, 0);
      var img = oGID.call(tc, 0, 0, w, h);
      noise(img.data);
      tc.putImageData(img, 0, 0);
      return t;
    }
    C.toDataURL = mark(function () {
      try { var t = noisyCopy(this); if (t) return oToDataURL.apply(t, arguments); } catch (e) {}
      return oToDataURL.apply(this, arguments);
    }, 'toDataURL');
    C.toBlob = mark(function () {
      try { var t = noisyCopy(this); if (t) return oToBlob.apply(t, arguments); } catch (e) {}
      return oToBlob.apply(this, arguments);
    }, 'toBlob');
    CR.getImageData = mark(function () {
      var img = oGID.apply(this, arguments);
      try { noise(img.data); } catch (e) {}
      return img;
    }, 'getImageData');

    // --- WebGL: GPU falsa coherente con el modelo ---
    [window.WebGLRenderingContext, window.WebGL2RenderingContext].forEach(function (Ctx) {
      if (!Ctx) return;
      var proto = Ctx.prototype, oGP = proto.getParameter;
      proto.getParameter = mark(function (pn) {
        if (pn === 37445) return P.gpuVendor;
        if (pn === 37446) return P.gpuRenderer;
        return oGP.apply(this, arguments);
      }, 'getParameter');
    });

    // --- Audio ---
    if (window.AudioBuffer) {
      var AB = AudioBuffer.prototype, oGCD = AB.getChannelData, seen = new WeakSet();
      AB.getChannelData = mark(function () {
        var data = oGCD.apply(this, arguments);
        if (!seen.has(data)) {
          seen.add(data);
          var r = rng(P.audioSeed);
          for (var i = 0; i < data.length; i += 100) data[i] += (r() - 0.5) * 1e-7;
        }
        return data;
      }, 'getChannelData');
    }
    if (window.AnalyserNode) {
      var AN = AnalyserNode.prototype, oFFD = AN.getFloatFrequencyData;
      AN.getFloatFrequencyData = mark(function (arr) {
        oFFD.apply(this, arguments);
        var r = rng(P.audioSeed);
        for (var i = 0; i < arr.length; i++) arr[i] += (r() - 0.5) * 0.1;
      }, 'getFloatFrequencyData');
    }
  } catch (err) {}
})();
""".trimIndent()
}
