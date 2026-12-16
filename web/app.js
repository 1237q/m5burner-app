/* M5Burner · 自绘客户端 v2.2 */
(function () {
  'use strict';

  var API = 'https://burner.m5stack.com/api/v1';
  var SITE = 'https://burner.m5stack.com';
  var view = document.getElementById('view');
  var tabbar = document.getElementById('tabbar');

  var icons = {
    home: '<svg viewBox="0 0 24 24" fill="currentColor"><path d="M11.2 2.6a1.2 1.2 0 0 1 1.6 0l8.2 7.3c.3.2.4.5.4.8v9.2c0 .8-.6 1.4-1.4 1.4h-4.9a.6.6 0 0 1-.6-.6v-4.9c0-.6-.5-1.1-1.1-1.1h-2.8c-.6 0-1.1.5-1.1 1.1v4.9c0 .3-.3.6-.6.6H4c-.8 0-1.4-.6-1.4-1.4v-9.2c0-.3.1-.6.4-.8z"/></svg>',
    cpu: '<svg viewBox="0 0 24 24" fill="currentColor"><path d="M7 5.4h10A1.6 1.6 0 0 1 18.6 7v10A1.6 1.6 0 0 1 17 18.6H7A1.6 1.6 0 0 1 5.4 17V7A1.6 1.6 0 0 1 7 5.4zm2.4 3.2v6.8h5.2V8.6z"/><path d="M2.6 8.2h1.9v2.2H2.6zm0 5.4h1.9v2.2H2.6zM19.5 8.2h1.9v2.2h-1.9zm0 5.4h1.9v2.2h-1.9zM8.2 2.6h2.2v1.9H8.2zm5.4 0h2.2v1.9h-2.2zM8.2 19.5h2.2v1.9H8.2zm5.4 0h2.2v1.9h-2.2z"/></svg>',
    search: '<svg viewBox="0 0 24 24" fill="currentColor"><path d="M10.6 3a7.6 7.6 0 0 1 5.9 12.4l4.1 4.1a1.1 1.1 0 0 1-1.5 1.5l-4.1-4.1A7.6 7.6 0 1 1 10.6 3zm0 2.2a5.4 5.4 0 1 0 0 10.8 5.4 5.4 0 0 0 0-10.8z"/></svg>',
    user: '<svg viewBox="0 0 24 24" fill="currentColor"><path d="M12 3.2a4.6 4.6 0 1 1 0 9.2 4.6 4.6 0 0 1 0-9.2z"/><path d="M12 13.9c4.5 0 8.2 2.6 8.2 5.9 0 1.1-.9 1.9-2 1.9H5.8c-1.1 0-2-.8-2-1.9 0-3.3 3.7-5.9 8.2-5.9z"/></svg>',
    trash: '<svg viewBox="0 0 24 24" fill="currentColor"><path d="M9.2 3h5.6c.5 0 .9.4.9.9v1.1h3.1a1 1 0 0 1 0 2H5.2a1 1 0 0 1 0-2h3.1V3.9c0-.5.4-.9.9-.9z"/><path d="M6.3 8.2h11.4l-.7 11.1c-.1 1-.9 1.7-1.9 1.7H8.9c-1 0-1.8-.7-1.9-1.7L6.3 8.2z"/></svg>',
    grid: '<svg viewBox="0 0 24 24" fill="currentColor"><path d="M3.4 3.4h7.2v7.2H3.4zM13.4 3.4h7.2v7.2h-7.2zM3.4 13.4h7.2v7.2H3.4zM13.4 13.4h7.2v7.2h-7.2z"/></svg>',
    usb: '<svg viewBox="0 0 24 24" fill="currentColor"><path d="M8.7 2.9h6.6c.8 0 1.4.6 1.4 1.4v4.6c0 .8-.6 1.4-1.4 1.4H8.7c-.8 0-1.4-.6-1.4-1.4V4.3c0-.8.6-1.4 1.4-1.4zm1 2.2v1.7h1.5V5.1zm3 0v1.7h1.5V5.1z"/><path d="M11.1 10.3h1.8v4.2l3.4 3.4-1.3 1.3-3.4-3.4-3.4 3.4-1.3-1.3 3.4-3.4z"/></svg>',
    play: '<svg viewBox="0 0 24 24" fill="currentColor"><path fill-rule="evenodd" d="M4.4 3.4h15.2a2.2 2.2 0 0 1 2.2 2.2v9.8a2.2 2.2 0 0 1-2.2 2.2H4.4a2.2 2.2 0 0 1-2.2-2.2V5.6a2.2 2.2 0 0 1 2.2-2.2zm.2 1.9v10.4h14.8V5.3z"/><path d="M9.7 7.4v7.2l6.1-3.6z"/><path d="M8.4 19h7.2v1.9H8.4z"/></svg>',
    folder: '<svg viewBox="0 0 24 24" fill="currentColor"><path d="M3.4 7.3c0-1.3 1-2.3 2.3-2.3h3.4c.6 0 1.2.2 1.6.6l1.5 1.5h6.1c1.3 0 2.3 1 2.3 2.3v7.5c0 1.3-1 2.3-2.3 2.3H5.7c-1.3 0-2.3-1-2.3-2.3z"/></svg>',
    download: '<svg viewBox="0 0 24 24" fill="currentColor"><path d="M11 3h2v9.2l3.2-3.2 1.4 1.4L12 16.2 6.4 10.4l1.4-1.4L11 12.2z"/><path d="M4.4 18h15.2v2.2H4.4z"/></svg>',
    chat: '<svg viewBox="0 0 24 24" fill="currentColor"><path d="M4.8 4h14.4A2.8 2.8 0 0 1 22 6.8v8A2.8 2.8 0 0 1 19.2 17.6H10.4l-4.6 3.3c-.8.6-1.8 0-1.8-.9v-2.4h-.8A2.8 2.8 0 0 1 2 14.8v-8A2.8 2.8 0 0 1 4.8 4zm1.4 4.4v1.8h11.6V8.4zm0 3.6v1.8h7.4v-1.8z"/></svg>'
  };

  /* ---------------- 原生桥 ---------------- */
  var pending = new Map();
  var seq = 0;

  window.__nativeResolve = function (id, body, stale) {
    var p = pending.get(id);
    if (!p) return;
    pending.delete(id);
    try {
      p.resolve({ data: JSON.parse(body), stale: !!stale });
    } catch (e) {
      p.reject(new Error('数据解析失败'));
    }
  };
  window.__nativeReject = function (id, msg) {
    var p = pending.get(id);
    if (!p) return;
    pending.delete(id);
    p.reject(new Error(msg || '网络异常'));
  };

  function callNative(method, url) {
    return new Promise(function (resolve, reject) {
      var id = 'q' + ++seq;
      pending.set(id, { resolve: resolve, reject: reject });
      try {
        Native[method](url, id);
      } catch (e) {
        pending.delete(id);
        reject(e);
      }
    });
  }

  var memCache = new Map();

  var SITE_INDEX = 'https://your-server.example.com/m5/index.json';
  var SITE_HOME = 'https://your-server.example.com/m5/';
  var SITE_DL = 'https://your-server.example.com/m5/dl';
  window.__m5dbg = function (msg) {
    var el = document.getElementById('dlSub');
    if (el) { el.textContent = msg; el.style.color = '#ff2a00'; }
  };
  // 先取 index.json 里的 APK 直链（文件名正确），失败用 /m5/dl（服务端 302 到最新包）
  function openApkLink(cb) {
    var sub = document.getElementById('dlSub');
    if (sub) { sub.textContent = '正在取最新安装包地址…'; sub.style.color = ''; }
    callNative('get', SITE_INDEX + '?t=' + Date.now()).then(function (r) {
      var d = (r && r.data) || {};
      var app = d.app || (d.data && d.data.app) || {};
      cb(app.url || SITE_DL);
    }).catch(function () { cb(SITE_DL); });
  }

  function openExternalLink(u) {
    try { Native.openExternal(u); return true; } catch (e) { }
    try { Native.open(u); return true; } catch (e2) { }
    try { location.href = u; return true; } catch (e3) { }
    return false;
  }

  window.__m5dl = function () {
    openApkLink(openExternalLink);
  };

  function wifiOnlyOn() { return localStorage.getItem('m5:wifiOnly') !== '0'; }

  function netIsCellular() {
    var c = navigator.connection || navigator.mozConnection || navigator.webkitConnection || null;
    if (!c) return false;
    return c.type === 'cellular' || c.type === 'wifi' ? c.type === 'cellular' : false;
  }

  function wifiBlocked() {
    if (!wifiOnlyOn() || !netIsCellular()) return false;
    Native.toast('已开启「仅 Wi-Fi 下载」，请连上 Wi-Fi 再试');
    return true;
  }

  function verParts(v) {
    return String(v || '0').split('.').map(function (x) { return Number(x) || 0; });
  }

  function verNewer(a, b) {
    var x = verParts(a), y = verParts(b), n = Math.max(x.length, y.length);
    for (var i = 0; i < n; i++) {
      if ((x[i] || 0) > (y[i] || 0)) return true;
      if ((x[i] || 0) < (y[i] || 0)) return false;
    }
    return false;
  }

  function flashLogs() {
    try { return JSON.parse(localStorage.getItem('m5:flashLogs') || '[]'); } catch (e) { return []; }
  }

  function saveFlashLog(kind) {
    try {
      if (!flashState) return;
      var recs = flashLogs();
      recs.unshift({
        at: Date.now(),
        name: flashState.firmwareName || '固件',
        ver: flashState.version || '',
        file: (flashState.file && flashState.file.name) || '',
        status: kind,
        log: (flashState.log || []).slice(-40)
      });
      localStorage.setItem('m5:flashLogs', JSON.stringify(recs.slice(0, 10)));
    } catch (e) { }
  }

  /* ---------- M5Burner 请求签名（协议 v1） ---------- */
  var WB_B64 = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-_';
  var WB_K = [
    0x428a2f98, 0x71374491, 0xb5c0fbcf, 0xe9b5dba5, 0x3956c25b, 0x59f111f1, 0x923f82a4, 0xab1c5ed5,
    0xd807aa98, 0x12835b01, 0x243185be, 0x550c7dc3, 0x72be5d74, 0x80deb1fe, 0x9bdc06a7, 0xc19bf174,
    0xe49b69c1, 0xefbe4786, 0x0fc19dc6, 0x240ca1cc, 0x2de92c6f, 0x4a7484aa, 0x5cb0a9dc, 0x76f988da,
    0x983e5152, 0xa831c66d, 0xb00327c8, 0xbf597fc7, 0xc6e00bf3, 0xd5a79147, 0x06ca6351, 0x14292967,
    0x27b70a85, 0x2e1b2138, 0x4d2c6dfc, 0x53380d13, 0x650a7354, 0x766a0abb, 0x81c2c92e, 0x92722c85,
    0xa2bfe8a1, 0xa81a664b, 0xc24b8b70, 0xc76c51a3, 0xd192e819, 0xd6990624, 0xf40e3585, 0x106aa070,
    0x19a4c116, 0x1e376c08, 0x2748774c, 0x34b0bcb5, 0x391c0cb3, 0x4ed8aa4a, 0x5b9cca4f, 0x682e6ff3,
    0x748f82ee, 0x78a5636f, 0x84c87814, 0x8cc70208, 0x90befffa, 0xa4506ceb, 0xbef9a3f7, 0xc67178f2
  ];

  function wbRot(x, n) { return (x >>> n) | (x << (32 - n)); }

  function wbSha256(msg) {
    var h = [0x6a09e667, 0xbb67ae85, 0x3c6ef372, 0xa54ff53a, 0x510e527f, 0x9b05688c, 0x1f83d9ab, 0x5be0cd19];
    var len = msg.length, bits = len * 8;
    var withOne = len + 1, pad = (56 - (withOne % 64) + 64) % 64;
    var total = withOne + pad + 8;
    var buf = new Uint8Array(total);
    buf.set(msg);
    buf[len] = 0x80;
    var hi = Math.floor(bits / 4294967296), lo = bits >>> 0;
    buf[total - 8] = (hi >>> 24) & 255; buf[total - 7] = (hi >>> 16) & 255;
    buf[total - 6] = (hi >>> 8) & 255; buf[total - 5] = hi & 255;
    buf[total - 4] = (lo >>> 24) & 255; buf[total - 3] = (lo >>> 16) & 255;
    buf[total - 2] = (lo >>> 8) & 255; buf[total - 1] = lo & 255;
    var w = new Array(64), i, j, off, a, b, c, d, e, f, g, hh, s0, s1, t1, t2, ch, maj;
    for (off = 0; off < total; off += 64) {
      for (i = 0; i < 16; i++) {
        j = off + i * 4;
        w[i] = ((buf[j] << 24) | (buf[j + 1] << 16) | (buf[j + 2] << 8) | buf[j + 3]) >>> 0;
      }
      for (i = 16; i < 64; i++) {
        s0 = (wbRot(w[i - 15], 7) ^ wbRot(w[i - 15], 18) ^ (w[i - 15] >>> 3)) >>> 0;
        s1 = (wbRot(w[i - 2], 17) ^ wbRot(w[i - 2], 19) ^ (w[i - 2] >>> 10)) >>> 0;
        w[i] = (w[i - 16] + s0 + w[i - 7] + s1) >>> 0;
      }
      a = h[0]; b = h[1]; c = h[2]; d = h[3]; e = h[4]; f = h[5]; g = h[6]; hh = h[7];
      for (i = 0; i < 64; i++) {
        s1 = (wbRot(e, 6) ^ wbRot(e, 11) ^ wbRot(e, 25)) >>> 0;
        ch = ((e & f) ^ (~e & g)) >>> 0;
        t1 = (hh + s1 + ch + WB_K[i] + w[i]) >>> 0;
        s0 = (wbRot(a, 2) ^ wbRot(a, 13) ^ wbRot(a, 22)) >>> 0;
        maj = ((a & b) ^ (a & c) ^ (b & c)) >>> 0;
        t2 = (s0 + maj) >>> 0;
        hh = g; g = f; f = e; e = (d + t1) >>> 0;
        d = c; c = b; b = a; a = (t1 + t2) >>> 0;
      }
      h[0] = (h[0] + a) >>> 0; h[1] = (h[1] + b) >>> 0; h[2] = (h[2] + c) >>> 0; h[3] = (h[3] + d) >>> 0;
      h[4] = (h[4] + e) >>> 0; h[5] = (h[5] + f) >>> 0; h[6] = (h[6] + g) >>> 0; h[7] = (h[7] + hh) >>> 0;
    }
    var out = new Uint8Array(32);
    for (i = 0; i < 8; i++) {
      out[i * 4] = (h[i] >>> 24) & 255; out[i * 4 + 1] = (h[i] >>> 16) & 255;
      out[i * 4 + 2] = (h[i] >>> 8) & 255; out[i * 4 + 3] = h[i] & 255;
    }
    return out;
  }

  function wbHmac(key, msg) {
    var k = key.length > 64 ? wbSha256(key) : key;
    var ipad = new Uint8Array(64), opad = new Uint8Array(64), i;
    for (i = 0; i < 64; i++) {
      var kb = i < k.length ? k[i] : 0;
      ipad[i] = kb ^ 0x36; opad[i] = kb ^ 0x5c;
    }
    var inner = new Uint8Array(64 + msg.length);
    inner.set(ipad); inner.set(msg, 64);
    var ih = wbSha256(inner);
    var outer = new Uint8Array(64 + 32);
    outer.set(opad); outer.set(ih, 64);
    return wbSha256(outer);
  }

  function wbHex(u8) {
    var s = '', i, v;
    for (i = 0; i < u8.length; i++) { v = u8[i]; s += (v < 16 ? '0' : '') + v.toString(16); }
    return s;
  }

  function wbB64u(u8) {
    var s = '', i, n, rest = u8.length % 3, lim = u8.length - rest;
    for (i = 0; i < lim; i += 3) {
      n = (u8[i] << 16) | (u8[i + 1] << 8) | u8[i + 2];
      s += WB_B64[(n >>> 18) & 63] + WB_B64[(n >>> 12) & 63] + WB_B64[(n >>> 6) & 63] + WB_B64[n & 63];
    }
    if (rest === 1) { n = u8[i] << 16; s += WB_B64[(n >>> 18) & 63] + WB_B64[(n >>> 12) & 63]; }
    else if (rest === 2) { n = (u8[i] << 16) | (u8[i + 1] << 8); s += WB_B64[(n >>> 18) & 63] + WB_B64[(n >>> 12) & 63] + WB_B64[(n >>> 6) & 63]; }
    return s;
  }

  function wbB64uDec(str) {
    var s = String(str).replace(/-/g, '+').replace(/_/g, '/');
    while (s.length % 4) s += '=';
    var bin = atob(s), out = new Uint8Array(bin.length), i;
    for (i = 0; i < bin.length; i++) out[i] = bin.charCodeAt(i);
    return out;
  }

  function wbAscii(str) {
    var out = new Uint8Array(str.length), i;
    for (i = 0; i < str.length; i++) out[i] = str.charCodeAt(i) & 255;
    return out;
  }

  function wbFrame(parts) {
    var total = 0, i, j, p, n, off = 0;
    for (i = 0; i < parts.length; i++) total += 4 + parts[i].length;
    var out = new Uint8Array(total);
    for (i = 0; i < parts.length; i++) {
      p = parts[i]; n = p.length;
      out[off] = (n >>> 24) & 255; out[off + 1] = (n >>> 16) & 255;
      out[off + 2] = (n >>> 8) & 255; out[off + 3] = n & 255;
      off += 4;
      for (j = 0; j < n; j++) out[off + j] = p.charCodeAt(j) & 255;
      off += n;
    }
    return out;
  }

  function wbRand16() {
    var u = new Uint8Array(16), i;
    if (window.crypto && window.crypto.getRandomValues) {
      window.crypto.getRandomValues(u);
      return u;
    }
    for (i = 0; i < 16; i++) u[i] = Math.floor(Math.random() * 256);
    return u;
  }

  function wbUUID() {
    var u = wbRand16(), s = '', i;
    u[6] = (u[6] & 0x0f) | 0x40;
    u[8] = (u[8] & 0x3f) | 0x80;
    for (i = 0; i < 16; i++) {
      s += (u[i] < 16 ? '0' : '') + u[i].toString(16);
      if (i === 3 || i === 5 || i === 7 || i === 9) s += '-';
    }
    return s;
  }

  var WB_HOST = 'https://burner.m5stack.com';
  var wbSess = null, wbSessP = null, wbSessUrl = WB_HOST + '/api/v1/auth/request-security/session';

  function wbSession(force) {
    var now = Date.now();
    if (!force && wbSess && now < wbSess.expiresAt - 60000) return Promise.resolve(wbSess);
    if (wbSessP) return wbSessP;
    wbSessP = fetch(wbSessUrl, {
      method: 'POST',
      cache: 'no-store',
      headers: { 'Accept': 'application/json' }
    }).then(function (r) {
      return r.text().then(function (t) {
        var j = JSON.parse(t), d = j && j.data;
        if (!d || !d.sessionId || !d.sessionKey) throw new Error('会话建立失败');
        wbSess = {
          id: d.sessionId,
          key: wbB64uDec(d.sessionKey),
          serverTime: d.serverTime,
          expiresAt: d.expiresAt,
          recv: Date.now()
        };
        wbSessP = null;
        return wbSess;
      });
    }).catch(function (e) {
      wbSessP = null;
      throw e;
    });
    return wbSessP;
  }

  function wbUtf8(str) {
    var out = [], i, c, c2, cp;
    for (i = 0; i < str.length; i++) {
      c = str.charCodeAt(i);
      if (c < 0x80) out.push(c);
      else if (c < 0x800) { out.push(0xc0 | (c >> 6), 0x80 | (c & 63)); }
      else if (c >= 0xd800 && c <= 0xdbff) {
        c2 = str.charCodeAt(++i);
        cp = 0x10000 + ((c - 0xd800) << 10) + (c2 - 0xdc00);
        out.push(0xf0 | (cp >> 18), 0x80 | ((cp >> 12) & 63), 0x80 | ((cp >> 6) & 63), 0x80 | (cp & 63));
      } else { out.push(0xe0 | (c >> 12), 0x80 | ((c >> 6) & 63), 0x80 | (c & 63)); }
    }
    return new Uint8Array(out);
  }

  function wbSplit(path) {
    var q = path.indexOf('?');
    var p = q < 0 ? path : path.slice(0, q);
    var s = q < 0 ? '' : path.slice(q + 1);
    if (p.charAt(0) !== '/') p = '/' + p;
    return { path: '/api/v1' + p, search: s };
  }

  function wbGet(path, tryNo) {
    tryNo = tryNo || 0;
    return wbSession(tryNo > 0).then(function (s) {
      var sp = wbSplit(path);
      var time = String(Math.round(s.serverTime + (Date.now() - s.recv)));
      var nonce = wbB64u(wbRand16());
      var emptyHash = wbHex(wbSha256(new Uint8Array(0)));
      var parts = ['1', 'webburner', s.id, 'GET', sp.path, sp.search, '',
        emptyHash, emptyHash, 'CN', '', time, nonce];
      var sig = wbB64u(wbHmac(s.key, wbFrame(parts)));
      return fetch(WB_HOST + sp.path + (sp.search ? '?' + sp.search : ''), {
        method: 'GET',
        cache: 'no-store',
        headers: {
          'Accept': '*/*',
          'language': 'CN',
          'X-Request-Id': wbUUID(),
          'X-WB-Version': '1',
          'X-WB-Session': s.id,
          'X-WB-Time': time,
          'X-WB-Nonce': nonce,
          'X-WB-Body': emptyHash,
          'X-WB-Signature': sig
        }
      }).then(function (r) {
        return r.text().then(function (t) {
          if (r.status === 200) {
            try { return JSON.parse(t); } catch (e) { throw new Error('数据解析失败'); }
          }
          if ((r.status === 403 || r.status === 401 || r.status === 429) && tryNo < 2) {
            wbSess = null;
            return new Promise(function (res) { setTimeout(res, 700 * (tryNo + 1)); })
              .then(function () { return wbGet(path, tryNo + 1); });
          }
          var msg = 'HTTP ' + r.status;
          try { var j = JSON.parse(t); if (j && j.msg) msg = j.msg; } catch (e) { }
          throw new Error(msg);
        });
      });
    });
  }

  function wbPost(path, obj, tryNo) {
    tryNo = tryNo || 0;
    var bodyStr = JSON.stringify(obj);
    var body = wbUtf8(bodyStr);
    var ct = 'application/json';
    return wbSession(tryNo > 0).then(function (s) {
      var sp = wbSplit(path);
      var time = String(Math.round(s.serverTime + (Date.now() - s.recv)));
      var nonce = wbB64u(wbRand16());
      var bodyHash = wbHex(wbSha256(body));
      var parts = ['1', 'webburner', s.id, 'POST', sp.path, sp.search, ct, bodyHash,
        wbHex(wbSha256(new Uint8Array(0))), 'CN', '', time, nonce];
      var sig = wbB64u(wbHmac(s.key, wbFrame(parts)));
      return fetch(WB_HOST + sp.path + (sp.search ? '?' + sp.search : ''), {
        method: 'POST',
        cache: 'no-store',
        headers: {
          'Accept': 'application/json',
          'Content-Type': ct,
          'language': 'CN',
          'X-Request-Id': wbUUID(),
          'X-WB-Version': '1',
          'X-WB-Session': s.id,
          'X-WB-Time': time,
          'X-WB-Nonce': nonce,
          'X-WB-Body': bodyHash,
          'X-WB-Signature': sig
        },
        body: bodyStr
      }).then(function (r) {
        return r.text().then(function (t) {
          if (r.status === 200) {
            try { return JSON.parse(t); } catch (e) { throw new Error('数据解析失败'); }
          }
          if ((r.status === 403 || r.status === 401 || r.status === 429) && tryNo < 2) {
            wbSess = null;
            return new Promise(function (res) { setTimeout(res, 700 * (tryNo + 1)); })
              .then(function () { return wbPost(path, obj, tryNo + 1); });
          }
          var msg = 'HTTP ' + r.status;
          try { var j = JSON.parse(t); if (j && j.msg) msg = j.msg; } catch (e) { }
          throw new Error(msg);
        });
      });
    });
  }

  /* 官方直连失败时，回落到自建中转缓存，保证列表/详情永远能看 */
  var WB_RELAY = 'https://your-server.example.com/m5/community';
  function wbRelay(path) {
    return fetch(WB_RELAY + path, { cache: 'no-store' }).then(function (r) {
      if (!r.ok) throw new Error('relay ' + r.status);
      return r.text();
    }).then(function (t) { return JSON.parse(t); });
  }

  function api(path) {
    return wbGet(path).catch(function () { return wbRelay(path); }).then(function (d) {
      try { memCache.set(path, d); } catch (e) { }
      return d;
    });
  }

  function apiCache(path) {
    if (memCache.has(path)) return Promise.resolve(memCache.get(path));
    return wbGet(path).catch(function () { return wbRelay(path); }).then(function (d) {
      try { memCache.set(path, d); } catch (e) { }
      return d;
    }).catch(function () { return null; });
  }

  /* ---------------- 工具 ---------------- */
  function esc(s) {
    return String(s == null ? '' : s)
      .replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;')
      .replace(/"/g, '&quot;');
  }

  function fmt(n) {
    n = Number(n || 0);
    if (n >= 100000000) return (n / 100000000).toFixed(1).replace('.0', '') + '亿';
    if (n >= 10000) return (n / 10000).toFixed(1).replace('.0', '') + '万';
    if (n >= 1000) return String(n);
    return String(n);
  }


  var deviceGlyphs = {
    keyboard: '<rect x="2.6" y="7.6" width="18.8" height="9.2" rx="2.2"/><path d="M5.4 10.4h1.4M8.6 10.4h1.4M11.8 10.4h1.4M15 10.4h1.4M18.2 10.4h1M7 13.4h10"/>',
    screen: '<rect x="3.2" y="4.4" width="17.6" height="15.2" rx="2.4"/><rect x="5.8" y="7" width="12.4" height="9" rx="1.2"/><path d="M8.4 18.2h6.4"/>',
    stick: '<rect x="7.6" y="2.6" width="8.8" height="18.8" rx="2.4"/><rect x="9.4" y="5.4" width="5.2" height="4.2" rx=".8"/><circle cx="12" cy="14.6" r="2.1"/><path d="M10.4 18.6h3.2"/>',
    atom: '<rect x="5.4" y="5.4" width="13.2" height="13.2" rx="2.2"/><circle cx="12" cy="12" r="3.4"/><path d="M12 2.6v2M12 19.4v2M2.6 12h2M19.4 12h2"/>',
    paper: '<rect x="4.4" y="3.2" width="15.2" height="17.6" rx="1.8"/><path d="M7.4 7.4h8.4M7.4 10.8h8.4M7.4 14.2h5.6"/><path d="M7.2 2.2v1.4"/>',
    stamp: '<rect x="4.6" y="6.8" width="14.8" height="10.4" rx="1.6"/><path d="M4.6 9.4H2.4M4.6 12h-2.4M4.6 14.6h-2.4M19.4 9.4h2.2M19.4 12h2.2M19.4 14.6h2.2"/>',
    unit: '<rect x="5.2" y="5.2" width="13.6" height="13.6" rx="1.6"/><rect x="8.4" y="8.4" width="7.2" height="7.2" rx="1"/><path d="M5.2 8.4H3M5.2 11.4H3M5.2 14.4H3M21 8.4h-2.2M21 11.4h-2.2M21 14.4h-2.2"/>',
    dial: '<circle cx="12" cy="4.6" r="2"/><path d="M10.4 6.2h3.2"/><rect x="6.4" y="6.8" width="11.2" height="14.2" rx="4.6"/><circle cx="12" cy="12.4" r="1.6"/><path d="M12 15.6h.01"/>',
    camera: '<rect x="2.8" y="5.6" width="18.4" height="13" rx="2.6"/><circle cx="12" cy="12.2" r="3.8"/><path d="M17.8 8.4h1.2"/>',
    robot: '<rect x="4.2" y="6.6" width="15.6" height="12.6" rx="3"/><circle cx="9.2" cy="12.4" r="1.4"/><circle cx="14.8" cy="12.4" r="1.4"/><path d="M12 2.6v4M10 17.6h4"/>',
    watch: '<circle cx="12" cy="12" r="6.2"/><path d="M12 9.2v3.4l2.2 1.4M9.6 6.2l.6-3h3.6l.6 3"/>',
    board: '<rect x="3.4" y="3.4" width="17.2" height="17.2" rx="2.4"/><circle cx="8.4" cy="8.4" r="1.8"/><circle cx="15.6" cy="15.6" r="1.8"/><path d="M11 11h2v2h-2z"/>'
  };


  // 官方设备图标：https://burner.m5stack.com/assets/device-icons/<name>
  var deviceIconMap = {
    AIR_QUALITY: 'airq', ARDUINO_NESSO_N1: 'nesso_n1', ATOM_SERIES: 'atom-lite', ATOM_S3: 'atoms3',
    ATOM_LITE: 'atom-lite', ATOM_MATRIX: 'atom-matrix', ATOMS3_LITE: 'atoms3-lite', ATOMS3R: 'atoms3r',
    CAPSULE: 'm5capsule', CARDPUTER: 'cardputer', CARDPUTER_ADV: 'cardputer-adv', CHAIN_DUALKEY: 'dualkey',
    CORE_SERIES: 'core', CORE2: 'core2', COREINK: 'coreink', CORES3: 'cores3', DIAL: 'dial',
    DINMETER: 'dinmeter', FIRE: 'fire', M5GO: 'core', NANOC6: 'nanoC6', PAPER: 'paper',
    PAPER_S3: 'papers3', PAPER_COLOR: 'papercolor', PAPER_MONO: 'papermono', POWERHUB: 'powerhub',
    STACKCHAN: 'stackchan', STAMP_SERIES: 'stamp-pico', STAMP_S3: 'stamps3', STAMP_PICO: 'stamp-pico',
    STAMP_C5: 'stamp-c5', STAMP_P4: 'stamp-p4', STATION: 'station', STICKC: 'stickc',
    STICKC_PLUS: 'stickcplus', STICKC_PLUS2: 'stickcplus2', STICKS3: 'sticks3', STOPWATCH: 'stopwatch',
    TAB5: 'tab5', TIMERCAM: 'timercam', TOUGH: 'tough', TOUGH_C5: 'tough', T_LITE: 't-lite',
    UNIT_C6L: 'unit-c6l', UNIT_POE_P4: 'unit-poep4'
  };

  function deviceIcon(d) {
    var code = String(d.deviceCode || '').toUpperCase();
    var file = deviceIconMap[code];
    if (!file) {
      var name = String(d.deviceName || '');
      if (/cardputer adv/i.test(name)) file = 'cardputer-adv';
      else if (/cardputer/i.test(name)) file = 'cardputer';
      else if (/atom/i.test(name)) file = 'atoms3';
      else if (/stick/i.test(name)) file = 'sticks3';
      else if (/paper/i.test(name)) file = 'paper';
      else if (/stamp/i.test(name)) file = 'stamp-pico';
      else if (/core/i.test(name)) file = 'core';
      else if (/dial/i.test(name)) file = 'dial';
    }
    if (!file) return deviceGlyph(d.deviceCode, d.deviceName);
    var glyph = deviceGlyph(d.deviceCode, d.deviceName);
    return '<img class="dev-photo" loading="lazy" src="' + SITE + '/assets/device-icons/' + file +
      '.png" alt="" onerror="this.style.display=' + "'none'" + ';this.nextElementSibling.style.display=' +
      "'grid'" + ';" /><span class="dev-fallback" aria-hidden="true">' + glyph + '</span>';
  }

  function deviceGlyph(code, name) {
    var s = String(code || '').toUpperCase() + ' ' + String(name || '').toUpperCase();
    var key = 'board';
    if (/CARDPUTER|TAB5|KEYBOARD|CARD_KIT/.test(s)) key = 'keyboard';
    else if (/STACKCHAN|XIAOZHI|ROBOT/.test(s)) key = 'robot';
    else if (/ATOM|CAPSULE|STICK_T2|NANO/.test(s)) key = 'atom';
    else if (/STICK/.test(s)) key = 'stick';
    else if (/DIAL|STOPWATCH/.test(s)) key = 'dial';
    else if (/PAPER|COREINK|INK/.test(s)) key = 'paper';
    else if (/STAMP/.test(s)) key = 'stamp';
    else if (/UNIT|METER|AIR_QUALITY|SENSOR|POWERHUB|CHAIN|STATION/.test(s)) key = 'unit';
    else if (/CAM|TIMERCAM|CAP/.test(s)) key = 'camera';
    else if (/CORE|FIRE|M5GO|TOUGH|MATRIX/.test(s)) key = 'screen';
    return '<svg class="dev-glyph" viewBox="0 0 24 24" fill="none" stroke="currentColor" ' +
      'stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round">' + deviceGlyphs[key] + '</svg>';
  }

  function initials(name) {
    var s = String(name || 'M5');
    var words = s.split(/[^A-Za-z0-9]+/).filter(Boolean);
    if (words.length >= 2) return (words[0][0] + words[1][0]).toUpperCase();
    if (words.length === 1) return words[0].slice(0, 2).toUpperCase();
    return s.slice(0, 2).toUpperCase();
  }

  function parseDesc(raw) {
    if (!raw) return '';
    if (typeof raw === 'object') return raw.content || '';
    try {
      var o = JSON.parse(raw);
      return o && o.content ? o.content : String(raw);
    } catch (e) {
      return String(raw);
    }
  }

  function md(src) {
    if (!src) return '';
    var text = String(src).replace(/\r\n/g, '\n');
    var blocks = [];
    text = text.replace(/```([\s\S]*?)```/g, function (_, code) {
      blocks.push('<pre><code>' + esc(code.replace(/^\n/, '')) + '</code></pre>');
      return '\n\u0000' + (blocks.length - 1) + '\u0000\n';
    });

    var html = esc(text)
      .replace(/\*\*([^*]+)\*\*/g, '<strong>$1</strong>')
      .replace(/`([^`]+)`/g, '<code>$1</code>')
      .replace(/\[([^\]]+)\]\((https?:\/\/[^\s)]+)\)/g, '<a href="$2">$1</a>')
      .replace(/(^|[\s：:，,、；;（(【\[])(https?:\/\/[^\s<]+)/g, function (m, pre, url) {
        return pre + '<a href="' + url + '">' + url + '</a>';
      });

    var lines = html.split('\n');
    var out = [];
    var inList = false;
    var para = [];

    function flushPara() {
      if (para.length) {
        out.push('<p>' + para.join(' ') + '</p>');
        para = [];
      }
    }
    function closeList() {
      if (inList) {
        out.push('</ul>');
        inList = false;
      }
    }

    for (var i = 0; i < lines.length; i++) {
      var line = lines[i];
      var trimmed = line.trim();
      if (!trimmed) {
        flushPara();
        closeList();
        continue;
      }
      var codeRef = trimmed.match(/^\u0000(\d+)\u0000$/);
      if (codeRef) {
        flushPara(); closeList();
        out.push(blocks[Number(codeRef[1])]);
        continue;
      }
      var h = trimmed.match(/^(#{1,4})\s+(.*)$/);
      if (h) {
        flushPara(); closeList();
        var lv = Math.min(h[1].length + 1, 4);
        out.push('<h' + lv + '>' + h[2] + '</h' + lv + '>');
        continue;
      }
      var li = trimmed.match(/^[-*•]\s+(.*)$/);
      if (li) {
        flushPara();
        if (!inList) { out.push('<ul>'); inList = true; }
        out.push('<li>' + li[1] + '</li>');
        continue;
      }
      if (/^>\s?/.test(trimmed)) {
        flushPara(); closeList();
        out.push('<p style="color:var(--text-3)">' + trimmed.replace(/^>\s?/, '') + '</p>');
        continue;
      }
      if (/^([-*_]\s*){3,}$/.test(trimmed)) {
        flushPara(); closeList();
        continue;
      }
      closeList();
      para.push(trimmed);
    }
    flushPara();
    closeList();
    return out.join('');
  }

  /* ---------------- 通用片段 ---------------- */
  function brandGlyph() {
    return '<svg viewBox="0 0 24 24" fill="currentColor"><rect x="5" y="4.6" width="14" height="6.2" rx="1.4"/><rect x="5" y="12.4" width="2.2" height="1.7" rx="0.75"/><rect x="7.95" y="12.4" width="2.2" height="1.7" rx="0.75"/><rect x="10.9" y="12.4" width="2.2" height="1.7" rx="0.75"/><rect x="13.85" y="12.4" width="2.2" height="1.7" rx="0.75"/><rect x="16.8" y="12.4" width="2.2" height="1.7" rx="0.75"/><rect x="5" y="15.1" width="2.2" height="1.7" rx="0.75"/><rect x="7.95" y="15.1" width="2.2" height="1.7" rx="0.75"/><rect x="10.9" y="15.1" width="2.2" height="1.7" rx="0.75"/><rect x="13.85" y="15.1" width="2.2" height="1.7" rx="0.75"/><rect x="16.8" y="15.1" width="2.2" height="1.7" rx="0.75"/><rect x="5" y="17.8" width="2.2" height="1.7" rx="0.75"/><rect x="7.95" y="17.8" width="8.1" height="1.7" rx="0.75"/><rect x="16.8" y="17.8" width="2.2" height="1.7" rx="0.75"/></svg>';
  }

  function topbar(title, sub, rightAction) {
    return '' +
      '<div class="topbar">' +
        '<div class="topbar-row">' +
          '<div>' +
            '<div class="brand-line">' +
              '<div class="brand-mark">' + brandGlyph() + '</div>' +
              '<div class="page-title">' + esc(title) + '</div>' +
            '</div>' +
            (sub ? '<div class="page-sub">' + esc(sub) + '</div>' : '') +
          '</div>' +
          (rightAction || '') +
        '</div>' +
      '</div>';
  }

  function subbar(title, right) {
    return '<div class="topbar sub"><div class="topbar-row">' +
      '<button class="icon-btn" data-act="back" aria-label="返回">' +
        '<svg viewBox="0 0 24 24" fill="currentColor"><path d="M10.6 3.6 4.2 12l6.4 8.4 1.7-1.3-4.6-6.1h12.9v-2.2H7.7l4.6-6.1z"/></svg>' +
      '</button>' +
      '<div class="sub-title">' + esc(title) + '</div>' +
      '<div class="sub-right">' + (right || '') + '</div>' +
    '</div></div>';
  }

  function searchEntry(placeholder) {
    return '<div class="searchbar" data-act="nav" data-route="search">' +
      icons.search + '<span>' + esc(placeholder || '搜索固件、设备、作者') + '</span></div>';
  }

  function fwCard(item, opts) {
    opts = opts || {};
    var cover = item.coverUrl;
    var thumb = cover
      ? '<img class="fw-cover" loading="lazy" src="' + esc(cover) + '" alt="" />'
      : '<div class="fw-cover-fallback">' + esc(initials(item.firmwareName)) + '</div>';
    var name = item.firmwareName || '未命名固件';
    var author = item.developerName || (item.developer && item.developer.nickname) || '';
    var stat = item.statistics || {};
    var dev = (item.supportedDevices && item.supportedDevices[0] && item.supportedDevices[0].deviceName) || '';
    var ver = (item.currentVersion && item.currentVersion.versionName) || '';
    var isOfficial = item.sourceType === 'OFFICIAL';
    var tags = '<div class="fw-tags">';
    if (isOfficial) tags += '<span class="tag official">官方</span>';
    if (dev) tags += '<span class="tag">' + esc(dev) + '</span>';
    if (ver) tags += '<span class="tag">' + esc(ver) + '</span>';
    if (item.rank) tags += '<span class="tag brand">No.' + item.rank + '</span>';
    tags += '</div>';
    var statRight = '';
    var score = item.weeklyScore || item.totalScore;
    if (opts.showDownload) {
      statRight = '<div class="fw-stats"><strong>' + fmt(stat.downloadCount || 0) + '</strong>下载</div>';
    } else if (score) {
      statRight = '<div class="fw-stats"><strong>' + fmt(score) + '</strong>' +
        (item.weeklyScore ? '本周热度' : '总下载') + '</div>';
    }
    return '<div class="fw-card" data-act="fw" data-id="' + esc(item.firmwareId) + '">' +
      thumb +
      '<div class="fw-main">' +
        '<div class="fw-name">' + esc(name) + '</div>' +
        '<div class="fw-sub">' + esc(author || '社区作者') + (opts.subExtra ? ' · ' + esc(opts.subExtra) : '') + '</div>' +
        tags +
      '</div>' + statRight + '</div>';
  }

  function loadingRow(text) {
    var cells = '';
    for (var i = 0; i < 9; i++) {
      cells += '<i style="animation-delay:' + (((i / 3 | 0) + (i % 3)) * 100) + 'ms"></i>';
    }
    return '<div class="loading"><div class="loader-px" aria-hidden="true">' + cells + '</div>' +
      '<span>' + esc(text || '正在加载') + '</span></div>';
  }

  function emptyState(title, sub) {
    return '<div class="empty"><strong>' + esc(title) + '</strong>' + esc(sub || '') + '</div>';
  }

  /* 分类中文名（与官网中文侧栏一致） */
  var CAT_ZH = {
    'Tools': '工具',
    'Games': '游戏',
    'UI & Launcher': '界面与启动器',
    'Utilities': '实用工具',
    'Security Research': '安全研究',
    'Network & Communication': '网络与通信',
    'IoT & Automation': '物联网与自动化',
    'Sensors & Monitoring': '传感器与监测',
    'Navigation & Tracking': '导航与追踪',
    'Audio & Media': '音频与媒体',
    'Camera & Vision': '摄像头与视觉',
    'Display & Art': '显示与艺术',
    'Productivity': '生产力工具',
    'Robotics & Control': '机器人与控制',
    'AI & Assistants': '人工智能与助手',
    'Development & Learning': '开发与学习',
    'E-books & Reading': '电子书与阅读',
    'Home Assistant': '智能家居',
    'Smart Home': '智能家居',
    'Other': '其他'
  };
  var CAT_CODE_ZH = {
    CODEX_TOOLS: '工具', GAMES: '游戏', UI_LAUNCHER: '界面与启动器', UTILITIES: '实用工具',
    SECURITY_RESEARCH: '安全研究', NETWORK_COMMUNICATION: '网络与通信', IOT_AUTOMATION: '物联网与自动化',
    SENSORS_MONITORING: '传感器与监测', NAVIGATION_TRACKING: '导航与追踪', MEDIA_AUDIO: '音频与媒体',
    HOME_ASSISTANT: '智能家居', SMART_HOME: '智能家居', OTHER: '其他',
    CAMERA_VISION: '摄像头与视觉', DISPLAY_ART: '显示与艺术', PRODUCTIVITY: '生产力工具',
    ROBOTICS_CONTROL: '机器人与控制', AI_ASSISTANTS: '人工智能与助手',
    DEVELOPMENT_LEARNING: '开发与学习', EBOOK_READING: '电子书与阅读'
  };

  function catZh(c) {
    if (!c) return '';
    if (typeof c === 'string') return CAT_ZH[c] || c;
    return CAT_CODE_ZH[c.categoryCode] || CAT_ZH[c.categoryName] || c.categoryName || '';
  }

  /* 分类 → 贴纸色：对应 M5 产品图上的彩色引脚标签 */
  function catClass(zh) {
    var s = String(zh || '');
    if (/游戏|Game|娱乐/i.test(s)) return 'cat-game';
    if (/界面|启动器|桌面|Launcher|UI/i.test(s)) return 'cat-ui';
    if (/工具|实用|系统|Utility|调试/i.test(s)) return 'cat-tool';
    if (/网络|通信|无线|WiFi|蓝牙|LoRa|Sensor|传感/i.test(s)) return 'cat-net';
    if (/显示|媒体|音频|艺术|摄像|摄像头/i.test(s)) return 'cat-media';
    return 'cat-other';
  }

  /* ---------------- 本客户端只做 Cardputer ADV 的固件社区 ---------------- */
  var ADV = { id: '2093000000000000012', name: 'Cardputer ADV', slug: 'cardputer-adv' };
  var advTotal = 0;           // ADV 固件总数：不带分类条件，与首页同口径
  var APP_VER = '6.69';

  /* ---------------- 路由 ---------------- */
  var stack = [{ name: 'home' }];
  var tabRoutes = { home: stack[0] };
  var renderToken = 0;

  function current() { return stack[stack.length - 1]; }

  /* 离开页面时记下滚动位置，返回时原位恢复 */
  function saveScroll() {
    var r = current();
    if (r && r.name !== 'flash') r._scroll = window.scrollY || 0;
  }

  function navigate(route, replace) {
    saveScroll();
    if (replace) {
      stack = [route];
      window.scrollTo(0, 0);
    } else {
      stack.push(route);
    }
    render();
  }

  window.m5back = function () {
    if (flashState && flashState.status === 'flashing') {
      Native.toast('烧录进行中，请等待完成或取消烧录');
      return true;
    }
    if (stack.length > 1) {
      saveScroll();
      stack.pop();
      render();
      return true;
    }
    return false;
  };

  function render() {
    var route = current();
    var token = ++renderToken;
    if (route.name !== 'flash') stopUsbWatch();
    if (route.name !== 'console' && stopConsole) stopConsole();
    if (homeTimer) { clearInterval(homeTimer); homeTimer = null; }
    updateTabbar(route);

    if (route.name === 'home') renderHome(token);
    else if (route.name === 'cats') renderBrowse(token, route);
    else if (route.name === 'devices') renderCategories(token);
    else if (route.name === 'search') renderSearch(token, route);
    else if (route.name === 'mine') renderMine(token);
    else if (route.name === 'settings-storage') renderSettingsStorage(token);
    else if (route.name === 'settings-update') renderSettingsUpdate(token);
    else if (route.name === 'settings-general') renderSettingsGeneral(token);
    else if (route.name === 'settings-about') renderSettingsAbout(token);
    else if (route.name === 'launcher') renderLauncher(token);
    else if (route.name === 'lanlink') renderLanLink(token);
    else if (route.name === 'batch-download') renderBatchDownload(token);
    else if (route.name === 'browse') renderBrowse(token, route);
    else if (route.name === 'firmware') renderFirmware(token, route);
    else if (route.name === 'flash') renderFlash(token, route);
    else if (route.name === 'local-fws') renderLocalFws(token);
    else if (route.name === 'local-fw') renderLocalFw(token, route);
    else if (route.name === 'userfw') renderUserFw(token);
    else if (route.name === 'userfw-fw') renderUserFwFw(token, route);
    else if (route.name === 'userfw-upload') renderUserFwUpload(token);
    else if (route.name === 'userfw-edit') renderUserFwEdit(token, route);
    else if (route.name === 'userfw-report') renderUserFwReport(token, route);
    else if (route.name === 'userfw-mine') renderUserFwMine(token);
    else if (route.name === 'msgs') renderMsgs(token);
    else if (route.name === 'cm-admin') renderCmAdmin(token);
    else if (route.name === 'userfw-inbox') renderUserFwInbox(token);
    else if (route.name === 'userfw-myrep') renderUserFwMyRep(token);
    else if (route.name === 'auth-reg') renderReg(token);
    else if (route.name === 'auth-reset') renderAuthReset(token);
    else if (route.name === 'login') renderLogin(token, route);
    else if (route.name === 'logs') renderLogs(token);
    else if (route.name === 'privacy') renderPrivacy(token);
    else if (route.name === 'notice') renderNotice(token);
    else if (route.name === 'console') renderConsole(token);

    if (route._scroll) {
      var y = route._scroll;
      requestAnimationFrame(function () {
        if (token === renderToken) window.scrollTo(0, y);
      });
    }
  }

  function updateTabbar(route) {
    var root = ['home', 'cats', 'devices', 'search', 'mine'].indexOf(route.name) >= 0;
    tabbar.style.display = root ? 'flex' : 'none';
    if (!root) return;
    var tabs = [
      { key: 'home', label: '首页', icon: icons.home },
      { key: 'cats', label: '固件', icon: icons.cpu },
      { key: 'mine', label: '我的', icon: icons.user }
    ];
    tabbar.innerHTML = tabs.map(function (t) {
      var on = t.key === route.name || (t.key === 'cats' && route.name === 'devices');
      return '<button class="tab' + (on ? ' active' : '') +
        '" data-act="tab" data-key="' + t.key + '"' + (on ? ' aria-current="page"' : '') + '>' + '<span class="tab-icon" aria-hidden="true">' + t.icon + '</span><span>' + t.label + '</span></button>';
    }).join('');
  }

  /* ---------------- 烧过的固件账本（用于更新提醒） ---------------- */
  function flashReco() {
    try { return JSON.parse(localStorage.getItem('m5:flashed') || '[]') || []; } catch (e) { return []; }
  }
  function recordFlash() {
    try {
      if (!flashState || !flashState.firmwareId) return;
      var list = flashReco().filter(function (x) { return x.id !== flashState.firmwareId; });
      list.unshift({
        id: flashState.firmwareId,
        name: flashState.firmwareName || '固件',
        ver: flashState.version || '',
        ts: Date.now()
      });
      localStorage.setItem('m5:flashed', JSON.stringify(list.slice(0, 12)));
    } catch (e) { }
  }

  /* ---------------- 首页（Cardputer ADV 固件社区） ---------------- */

  var assistantInstall = 'npx -y clawhub install m5stack-assistant';
  var assistantPage = 'https://clawhub.ai/yuyun2000/skills/m5stack-assistant';

  var assistantMcp = 'https://mcp.m5stack.com/sse';
  function firmwareDevelopmentPrompt() {
    return [
      '# 我想开发的 Cardputer ADV 固件',
      '',
      '我想开发什么：【填写功能】',
      '我想用它做什么：【填写使用场景】',
      '我希望怎么操作：【可选，填写按键和屏幕表现】',
      '',
      '请按下面的开发规则完成这个需求。如果我附了源码，先检查现有工程并保留已有功能。只有缺少影响实现的关键信息时再问我。',
      '',
      '---',
      '',
      cardputerFirmwareSkill
    ].join('\n');
  }

  function firmwareDevCard() {
    return '<details class="firmware-dev">' +
      '<summary><div><h2>M5Stack 固件开发助手</h2>' +
      '<span>先写你想开发什么，再交给 AI</span></div></summary>' +
      '<div class="firmware-dev-body">' +
        '<p>复制后，在发给 AI 的消息开头填上你想开发的功能和用途。要修改已有固件时，再附上源码和编译配置。</p>' +
        '<div class="firmware-dev-actions">' +
          '<button type="button" class="lib-burn" data-act="copy-firmware-skill">复制提示词</button>' +
        '</div>' +
        '<details class="firmware-dev-option"><summary>M5Stack 助手 Skill</summary>' +
        '<p>在 OpenClaw 中安装官方 m5stack-assistant，配置 MCP 后可检索板型、引脚、API 和示例。</p>' +
        '<code>' + esc(assistantMcp) + '</code>' +
        '<div class="firmware-dev-actions"><button type="button" class="lib-burn" data-act="copy-assistant-mcp">复制 MCP 地址</button></div>' +
        '<ol>' +
          '<li>在安装了 Node.js 和 OpenClaw 的电脑上，进入 OpenClaw 工作区，在终端运行：</li>' +
        '</ol>' +
        '<code>' + esc(assistantInstall) + '</code>' +
        '<div class="firmware-dev-actions">' +
          '<button type="button" class="lib-burn" data-act="assistant-copy">复制命令</button>' +
          '<button type="button" class="link-btn" data-act="open-url" data-url="' + esc(assistantPage) + '">查看 ClawHub</button>' +
          '<button type="button" class="link-btn" data-act="open-url" data-url="https://chat.m5stack.com/">MCP 配置</button>' +
        '</div>' +
        '<ol start="2">' +
          '<li>按 M5Stack 页面配置 MCP 后，新开 OpenClaw 会话，让它使用 m5stack-assistant，并发出你本次的开发需求。</li>' +
          '<li>用 Arduino、PlatformIO 或 ESP-IDF 编译并导出整包 .bin，传到手机后点首页「导入并烧录」。</li>' +
        '</ol>' +
      '</details></div></details>';
  }

  function renderHome(token) {
    view.innerHTML =
      topbar('Cardputer ADV', '') +
      '<div class="home-content">' +
        '<div class="home-tools"><section class="dev-card" aria-label="USB 烧录">' +
          '<div id="devCard" aria-live="polite">' + devCardHtml() + '</div>' +
          '<button class="home-import" data-act="lib-import">' + icons.download + '导入并烧录</button>' +
          '<p class="dev-help">选择整包 .bin，连接并授权后自动烧录。</p>' +
        '</section>' +
        '<button class="console-entry" data-act="serial-console"><span class="tool-icon" aria-hidden="true">' + icons.usb +
          '</span><span>USB 串口调试</span><span class="tool-chevron" aria-hidden="true">›</span></button>' +
        '<button class="console-entry" data-act="bin-emulator"><span class="tool-icon" aria-hidden="true">' + icons.play +
          '</span><span>模拟运行 .bin</span><span class="tool-chevron" aria-hidden="true">›</span></button>' +
        '<button class="console-entry" data-act="nav" data-route="launcher"><span class="tool-icon" aria-hidden="true">' + icons.grid +
          '</span><span>M5Launcher 多固件</span><span class="tool-chevron" aria-hidden="true">›</span></button>' +
        '<button class="console-entry" data-act="open-fae"><span class="tool-icon" aria-hidden="true">' + icons.chat +
          '</span><span>M5Stack AI FAE</span><span class="tool-chevron" aria-hidden="true">\u203a</span></button>' +
        '</div>' +
        '<button class="console-entry" data-act="nav" data-route="local-fws">' +
          '<span class="tool-icon" aria-hidden="true">' + icons.folder + '</span>' +
          '<span class="entry-main"><span class="entry-title">本机固件</span>' +
          '<span class="entry-stats" id="libStats"></span></span>' +
          '<span class="tool-chevron" aria-hidden="true">›</span></button>' +
        firmwareDevCard() +
      '</div>';

    refreshLib(token);
    watchDevice(token);
  }

  var stopConsole = null;

  var consoleUsbFlags = [
    '-DARDUINO_USB_MODE=1',
    '-DARDUINO_USB_CDC_ON_BOOT=1'
  ].join('\n');

  var consoleLogExample = [
    '#include <Arduino.h>',
    '',
    'void setup() {',
    '    Serial.begin(115200);',
    '    Serial.println("[启动] Cardputer ADV 已就绪");',
    '}',
    '',
    'void loop() {',
    '    static unsigned long lastLog = 0;',
    '    const unsigned long now = millis();',
    '    if (now - lastLog >= 1000) {',
    '        lastLog = now;',
    '        Serial.println("[测试] USB 日志正常");',
    '    }',
    '}'
  ].join('\n');

  var consoleAiPrompt = [
    '请帮我给 M5Stack Cardputer ADV（ESP32-S3）的固件加 USB 串口调试日志。我用安卓 M5Burner 的「USB 串口调试」页查看日志。',
    '',
    '如果我发了源码，请先查看项目结构和现有编译配置，然后直接修改项目，保留原有功能。若我只发了 .bin 或还没发源码，请先告诉我需要提供哪些源码文件；也可以单独给我一个最小测试项目。',
    '',
    '如果 OpenClaw 已加载 m5stack-assistant 且官方 MCP 可用，请先调用 knowledge_search 核对 Cardputer ADV 的板型、USB Serial/JTAG 配置、适用 API 和官方示例；需要完整技术解释时用 knowledge_answer。核对当前依赖版本后再改源码。未安装时，在电脑的 OpenClaw 工作区运行：' + assistantInstall,
    'MCP 不可用时，请查阅 M5Stack 官方文档并核对现有项目依赖。交付时附上关键依据，说明哪些配置未能确认。',
    '',
    '日志要求：',
    '1. 将 UTF-8 中文日志输出到板子的原生 USB Serial/JTAG。Arduino 项目请启用 Hardware CDC and JTAG 与 USB CDC On Boot；PlatformIO 的 Arduino 项目检查 ARDUINO_USB_MODE=1 和 ARDUINO_USB_CDC_ON_BOOT=1。初始化后用 Serial 输出，保持 115200。ESP-IDF 项目请按实际版本配置 USB Serial/JTAG 控制台。',
    '2. 记录启动、关键按键和操作、状态变化、错误原因。每条日志换行，避免高频刷屏。不要让固件一直等串口连接才启动，也不要把密码或密钥写进日志。',
    '3. 给一个连上 App 之后可以重复触发的测试动作，例如按键后输出一条中文日志；独立测试项目可以改为每秒输出一条。',
    '',
    '请交付修改后的源码、编译步骤和串口验证步骤。能实际编译时，请提供适合从 0x0 烧录的 Cardputer ADV 整包 .bin（引导程序、分区表、应用）；如果没编译，请明确说明。'
  ].join('\n');

  function consoleHelp() {
    return '<details class="firmware-dev console-help">' +
      '<summary><div><h2>让 AI 给固件加日志</h2><span>复制提示词，和固件源码一起发给 AI</span></div></summary>' +
      '<div class="firmware-dev-body">' +
      '<p>把提示词和固件源码一起发给 AI。拿到重新编译的整包 .bin 后，刷入设备并回到此页查看日志。</p>' +
      '<button class="lib-burn console-ai-copy" data-act="copy-console-ai">复制提示词给 AI</button>' +
      '<details class="console-manual"><summary>手动配置和代码示例</summary>' +
      '<p><strong>1. 启用原生 USB 串口</strong><br>PlatformIO：把下面两行加到 <code class="inline-code">platformio.ini</code> 的 <code class="inline-code">build_flags</code> 下。已有同名配置时替换原值。Arduino IDE：选择 Hardware CDC and JTAG，并将 USB CDC On Boot 设为 Enabled。</p>' +
      '<pre><code>' + esc(consoleUsbFlags) + '</code></pre>' +
      '<button class="lib-burn" data-act="copy-console-flags">复制 USB 配置</button>' +
      '<p><strong>2. 让固件打印日志</strong><br>新建测试项目可直接粘贴整段代码。已有项目时，只把函数体里的语句合并到现有的 <code class="inline-code">setup()</code> 和 <code class="inline-code">loop()</code>。</p>' +
      '<pre><code>' + esc(consoleLogExample) + '</code></pre>' +
      '<button class="lib-burn" data-act="copy-console-example">复制日志示例</button>' +
      '<p>连接后每秒会看到一条「USB 日志正常」。验证成功后，可以把定时测试改成在实际操作或状态变化发生时打印。</p>' +
      '</details></div></details>';
  }

  function renderConsole(token) {
    view.innerHTML = subbar('USB 串口调试', '') +
      '<section class="console-page">' +
      '<div class="console-controls"><p>连接 Cardputer ADV 后查看 USB 日志。桥接串口使用 115200。</p>' +
      '<label for="consoleDevice">USB 设备</label><select id="consoleDevice"></select>' +
      '<div class="console-actions">' +
      '<button class="lib-burn console-connect" id="consoleConnect">连接</button>' +
      '<button class="lib-burn" id="consoleRefresh">刷新设备</button>' +
      '<button class="lib-burn" id="consoleClear">清空显示</button>' +
      '<button class="lib-burn" id="consoleProbe" disabled>发送换行探测</button></div>' +
      '<p id="consoleStatus" role="status">正在读取 USB 设备…</p></div>' +
      '<div class="console-log-panel"><h2>串口日志</h2>' +
      '<pre id="consoleOutput" class="console-output" aria-label="串口日志" tabindex="0"></pre>' +
      consoleHelp() + '</div></section>';

    var port = document.getElementById('consoleDevice');
    var connect = document.getElementById('consoleConnect');
    var refreshButton = document.getElementById('consoleRefresh');
    var probe = document.getElementById('consoleProbe');
    var output = document.getElementById('consoleOutput');
    var status = document.getElementById('consoleStatus');
    var connected = false;
    var session = 0;
    var idlePolls = 0;
    var hasLog = false;
    var timer;

    function refreshDevices() {
      var selection = port.value;
      connect.disabled = refreshButton.disabled = true;
      return nativeApi('usbList', []).then(function (data) {
        if (token !== renderToken || connected) return;
        refreshButton.disabled = false;
        port.textContent = '';
        (data.devices || []).forEach(function (device) {
          port.add(new Option(device.name, device.id));
        });
        if (Array.prototype.some.call(port.options, function (option) { return option.value === selection; })) {
          port.value = selection;
        }
        connect.disabled = !port.options.length;
        status.textContent = connect.disabled ? '未检测到 USB 串口，请接线后刷新。' : '请选择要调试的设备。';
      }).catch(function () {
        refreshButton.disabled = false;
        status.textContent = '读取 USB 设备失败，请刷新。';
      });
    }

    function poll() {
      var reading = session;
      nativeApi('monitorRead', []).then(function (data) {
        if (token !== renderToken || session !== reading || !connected) return;
        if (data.text) {
          hasLog = true;
          status.textContent = '已连接 · 正在接收日志';
          var atBottom = output.scrollHeight - output.scrollTop - output.clientHeight < 24;
          output.textContent = (output.textContent + data.text).slice(-32768);
          if (atBottom) output.scrollTop = output.scrollHeight;
        }
        if (data.active) {
          if (!hasLog && ++idlePolls === 12) {
            status.textContent = 'USB 已连接，尚未收到日志。可点「发送换行探测」，并确认固件通过 USB 输出日志。';
          }
          timer = setTimeout(poll, 350);
        }
        else {
          disconnect(data.message || '串口已关闭');
        }
      }).catch(function () {
        if (session === reading) disconnect('读取串口日志失败');
      });
    }

    function disconnect(message) {
      if (token !== renderToken) return;
      session++;
      clearTimeout(timer);
      if (connected) Native.monitorStop();
      connected = false;
      probe.disabled = true;
      connect.disabled = !port.options.length;
      connect.textContent = '连接';
      port.disabled = false;
      refreshButton.disabled = false;
      status.textContent = message;
    }

    stopConsole = function () {
      clearTimeout(timer);
      if (connected) Native.monitorStop();
      stopConsole = null;
    };

    connect.disabled = true;
    refreshButton.onclick = refreshDevices;
    probe.onclick = function () {
      var probing = session;
      probe.disabled = true;
      nativeApi('monitorProbe', []).then(function () {
        if (token !== renderToken || !connected || session !== probing) return;
        if (!hasLog) status.textContent = '已发送一个换行，等待固件输出…';
      }).catch(function (e) {
        if (token === renderToken && connected && session === probing) {
          status.textContent = e.message || '发送探测失败';
        }
      }).finally(function () {
        if (token === renderToken && connected && session === probing) probe.disabled = false;
      });
    };
    document.getElementById('consoleClear').onclick = function () { output.textContent = ''; };
    connect.onclick = function () {
      if (connected) { disconnect('已断开'); return; }
      var deviceId = port.value;
      if (!deviceId) return;
      connect.disabled = port.disabled = refreshButton.disabled = true;
      status.textContent = '等待 USB 授权…';
      nativeApi('usbPermission', [deviceId]).then(function (result) {
        if (token !== renderToken) return;
        if (!result.granted) throw new Error('USB 权限未授予');
        connected = true;
        return nativeApi('monitorStart', [deviceId]).then(function () {
          if (token !== renderToken) return;
          connect.disabled = probe.disabled = false;
          idlePolls = 0;
          hasLog = false;
          connect.textContent = '断开';
          status.textContent = '已连接 · 等待固件输出日志';
          poll();
        });
      }).catch(function (e) { disconnect(e.message || '连接串口失败'); });
    };
    refreshDevices();
  }

  var devCache = [];

  function devCardHtml() {
    var dev = devCache[0];
    var multiple = devCache.length > 1;
    var ready = !!dev && dev.permission && !multiple;
    var status = !dev ? '未连接' : multiple ? devCache.length + ' 台设备' : ready ? '已就绪' : '待授权';
    var detail = !dev ? '通过 USB-C 数据线连接设备' : multiple ? '导入后选择要烧录的设备' :
      (dev.name || 'Cardputer ADV') + ' · ' + (dev.native ? '原生 USB' : '桥接串口');
    return '<div class="dev-top">' +
        '<div class="tool-icon dev-icon" aria-hidden="true"><img src="dev-cardputer.jpg" alt=""></div>' +
        '<div class="dev-info">' +
          '<div class="dev-heading"><h2>USB 烧录</h2>' +
            '<span class="dev-state' + (ready ? ' on' : dev ? ' waiting' : '') +
            '"><span class="dev-dot"></span>' + esc(status) + '</span></div>' +
          '<div class="dev-detail" title="' + esc(detail) + '">' + esc(detail) + '</div>' +
        '</div>' +
        '<button class="dev-refresh" data-act="dev-refresh" aria-label="刷新连接状态">' +
          '<svg viewBox="0 0 24 24" fill="currentColor"><path d="M12 5V1L7 6l5 5V7a5 5 0 1 1-5 5H5a7 7 0 1 0 7-7z"/></svg>' +
        '</button>' +
      '</div>';
  }

  function paintDev(devs) {
    devCache = devs || [];
    var box = document.getElementById('devCard');
    if (!box) return;
    var html = devCardHtml();
    if (box.__devHtml === html) return;   // 状态没变就不重绘，避免打断点击
    box.__devHtml = html;
    box.innerHTML = html;
  }

  var libItems = [];
  var libToken = 0;

  function refreshLib(token) {
    var tk = token || renderToken;
    nativeApi('localFwList', []).then(function (d) {
      if (tk !== renderToken) return;
      libItems = d.files || [];
      paintLib();
    }).catch(function () {
      var box = document.getElementById('libList');
      if (tk === renderToken && box) box.innerHTML = emptyState('读取失败', '无法访问本地固件目录');
    });
  }

  function paintLib() {
    var box = document.getElementById('libList');
    var bytes = libItems.reduce(function (sum, item) { return sum + Number(item.size || 0); }, 0);
    var st = document.getElementById('libStats');
    if (st) st.textContent = libItems.length + ' 项 · ' + fmtSize(bytes);
    if (!box) return;
    if (!libItems.length) {
      box.innerHTML =
        '<div class="lib-empty">' +
          '<div class="lib-empty-ico" aria-hidden="true">' + icons.cpu + '</div>' +
          '<div><div class="lib-name">还没有本机固件</div>' +
          '<div class="lib-meta">导入或下载的固件会保存在这里。</div></div>' +
        '</div>';
      return;
    }
    box.innerHTML = libItems.map(libCard).join('');
  }

  function libCard(it) {
    var name = it.name || it.file || '本地固件';
    var version = it.version ? 'v' + String(it.version).replace(/^v+/i, '') : '';
    var meta = [version, fmtSize(it.size), it.time ? dateFromMs(it.time) : ''].filter(Boolean).join(' · ');
    var cover = '<span>' + esc(initials(name)) + '</span>' +
      (it.cover ? '<img loading="lazy" src="' + esc(it.cover) + '" alt="" onerror="this.remove()" />' : '');
    return '<div class="lib-item">' +
      '<div class="lib-item-header" data-act="lib-open" role="button" tabindex="0"' +
        ' data-file="' + esc(it.file || '') + '" data-path="' + esc(it.path || '') +
        '" data-name="' + esc(name) + '" data-size="' + (it.size || 0) +
        '" data-version="' + esc(it.version || '') + '" data-author="' + esc(it.author || '') +
        '" data-cover="' + esc(it.cover || '') + '" data-ctime="' + (it.time || 0) +
        '" data-note="' + esc(it.note || '') + '" data-fwid="' + esc(it.firmwareId || '') + '">' +
      '<div class="lib-thumb" aria-hidden="true">' + cover + '</div>' +
      '<div class="lib-main"><div class="lib-name" title="' + esc(name) + '">' + esc(name) + '</div>' +
      '<div class="lib-meta">' + esc(meta) + '</div>' +
      (it.note ? '<div class="lib-note-preview" title="' + esc(it.note) + '">' + esc(it.note) + '</div>' : '') +
      '</div></div>' +
      '<div class="lib-item-actions">' +
      '<button class="lib-burn" data-act="lib-burn" aria-label="' + esc('烧录 ' + name) +
        '" data-path="' + esc(it.path) + '" data-name="' + esc(name) +
        '" data-size="' + (it.size || 0) + '" data-cover="' + esc(it.cover || '') +
        '" data-version="' + esc(it.version || '') + '" data-author="' + esc(it.author || '') + '">烧录</button>' +
      '<button class="lib-burn" data-act="lib-simulate" data-path="' + esc(it.path) +
        '" aria-label="' + esc('模拟 ' + name) + '">模拟</button>' +
      '<button class="lib-burn" data-act="lib-note" data-file="' + esc(it.file) +
        '" aria-label="' + esc('编辑备注 ' + name) + '">备注</button>' +
      '<button class="lib-del" data-act="lib-del" data-file="' + esc(it.file) +
        '" aria-label="' + esc('删除 ' + name) + '">' + icons.trash + '</button>' +
      '</div></div>';
  }

  function dateFromMs(ms) {
    var d = new Date(Number(ms));
    if (isNaN(d.getTime())) return '';
    var m = String(d.getMonth() + 1);
    var day = String(d.getDate());
    if (m.length < 2) m = '0' + m;
    if (day.length < 2) day = '0' + day;
    return m + '/' + day;
  }

  var homeTimer = null;

  function watchDevice(token) {
    function tick() {
      nativeApi('usbList', []).then(function (d) {
        if (token !== renderToken) return;
        paintDev(d.devices || []);
      }).catch(function () { });
    }
    tick();
    homeTimer = setInterval(tick, 1800);
  }

  /* ---------------- 分类页（ADV） ---------------- */
  function renderCategories(token) {
    view.innerHTML = '<div style="padding-top:calc(10px + env(safe-area-inset-top, 0px))"></div>' + '<div class="cat-list" id="catList">' + loadingRow() + '</div>';
    var box = document.getElementById('catList');

    function paint(list) {
      if (token !== renderToken || !box) return;
      var bag = catCache[ADV.id] || {};
      box.innerHTML = list.map(function (c) {
        var n = bag[c.categoryId];
        return '<div class="cat-row" data-act="category" data-id="' + esc(c.categoryId) +
          '" data-name="' + esc(catZh(c)) + '">' +
          '<span class="cat-row-name">' + esc(catZh(c)) + '</span>' +
          '<span class="cat-row-n" data-cnt="' + esc(c.categoryId) + '">' + (n || '') + '</span>' +
          '<span class="chev">›</span></div>';
      }).join('');
      loadCatCounts().then(function (b) {
        if (token !== renderToken) return;
        Array.prototype.forEach.call(box.querySelectorAll('[data-cnt]'), function (el) {
          el.textContent = b[el.getAttribute('data-cnt')] || '';
        });
      });
    }
    apiCache('/firmware-categories').then(function (c) { if (c && c.data) paint(c.data); });
    api('/firmware-categories').then(function (f) { paint(f.data); }).catch(function () {
      if (token === renderToken && box) box.innerHTML = emptyState('分类加载失败', '请检查网络后重试');
    });
  }

  /* ---------------- 搜索页 ---------------- */
  var recentSearches = [];

  function renderSearch(token) {
    view.innerHTML =
      '<div class="search-head">' +
      '<div class="search-input-wrap">' +
        icons.search +
        '<input class="search-input" id="searchInput" type="search" placeholder="固件名称 / 关键词" autocomplete="off" />' +
        '<button class="clear-btn" data-act="search-clear">×</button>' +
      '</div>' +
      '<span class="cancel" data-act="search-cancel">取消</span>' +
      '</div>' +
      '<div id="searchBody"></div>';

    var input = document.getElementById('searchInput');
    var body = document.getElementById('searchBody');
    var timer = null;

    renderRecent();

    input.addEventListener('input', function () {
      clearTimeout(timer);
      var kw = input.value.trim();
      if (!kw) { renderRecent(); return; }
      timer = setTimeout(function () { runSearch(kw); }, 420);
    });
    input.addEventListener('keydown', function (e) {
      if (e.key === 'Enter') {
        e.preventDefault();
        input.blur();
        var kw = input.value.trim();
        if (kw) runSearch(kw);
      }
    });
    setTimeout(function () { try { input.focus(); } catch (e) { } }, 120);

    function renderRecent() {
      recentSearches = JSON.parse(localStorage.getItem('recent') || '[]');
      if (!recentSearches.length) {
        body.innerHTML = emptyState('搜索固件', '试试 Launcher、Bruce、Meshtastic');
        return;
      }
      body.innerHTML = '<div class="section-head"><div class="section-title" style="font-size:14px">最近搜索</div>' +
        '<div class="section-more" data-act="recent-clear">清空</div></div>' +
        '<div class="chips">' + recentSearches.map(function (k) {
          return '<span class="tag" style="height:26px;padding:0 10px;font-size:12px" data-act="recent" data-kw="' +
            esc(k) + '">' + esc(k) + '</span>';
        }).join('') + '</div>';
    }

    function runSearch(kw) {
      if (token !== renderToken) return;
      body.innerHTML = loadingRow('正在搜索');
      recentSearches = [kw].concat(recentSearches.filter(function (x) { return x !== kw; })).slice(0, 8);
      localStorage.setItem('recent', JSON.stringify(recentSearches));

      api('/firmwares?pageSize=30&deviceId=' + ADV.id + '&keyword=' + encodeURIComponent(kw)).then(function (d) {
        if (token !== renderToken) return;
        var rows = d.rows || [];
        body.innerHTML = '<div class="result-n">' + (d.total || rows.length) + ' 个结果</div>' +
          (rows.length ? '<div class="fw-grid">' + rows.map(gridCard).join('') + '</div>' : emptyState('没有找到相关固件', '换个关键词试试'));
      }).catch(function () {
        if (token === renderToken) body.innerHTML = emptyState('搜索失败', '网络不给力，请稍后重试');
      });
    }
  }

  /* ---------------- 我的 ---------------- */
  function renderMine(token) {
    var auto = localStorage.getItem('m5:autoZh') === '1';
    var wifi = localStorage.getItem('m5:wifiOnly') !== '0';
    var logCount = flashLogs().length;
    view.innerHTML =
      '<div class="mine-head" style="padding-top:calc(18px + env(safe-area-inset-top, 0px))">' +
        '<div class="brand-mark lg">' + brandGlyph() + '</div>' +
        '<div><div class="mine-name">Cardputer ADV 固件社区</div>' +
        '<div class="mine-sub">v' + APP_VER + ' · ESP32-S3 原生 USB 烧录</div></div>' +
      '</div>' +
      '<div class="group">' +
        '<div class="list-row" data-act="nav" data-route="login"><div><div>玩家社区账号</div>' +
          '<div class="row-sub">' + (function () { var a = authGet(); return a && a.token ? ('已登录 · ' + esc((a.user && a.user.nick) || '玩家')) : '未登录 · 上传固件需要登录'; })() + '</div></div>' +
          '<span class="row-val">›</span></div>' +

        ((function () {
          var a0 = authGet();
          var adm = a0 && a0.token && a0.user && a0.user.adm;
          return adm
            ? '<div class="list-row" data-act="open-admin"><div><div>管理后台</div>' +
                '<div class="row-sub">' + esc(adm.label || '管理员') + ' · 固件审核 · 反馈 · 举报 · 账号</div></div>' +
                '<span class="row-val">›</span></div>'
            : '';
        })()) +
        ((function () { var a0 = authGet(); return a0 && a0.token; })()
          ? '<div class="list-row" data-act="nav" data-route="userfw-mine"><div><div>我的固件</div>' +
              '<div class="row-sub">管理自己发布的固件 · 改资料 · 换封面 · 换新版本</div></div>' +
              '<span id="mineFwBadge"><span class="row-val">›</span></span></div>'
          : '') +
        '<div class="list-row" data-act="nav" data-route="msgs"><div><div>消息</div>' +
          '<div class="row-sub">站长通知 · 审核结果 · 举报处理</div></div>' +
          '<span id="mineMsgBadge"><span class="row-val">›</span></span></div>' +
        '<div class="list-row" data-act="nav" data-route="settings-storage"><div><div>存储管理</div>' +
          '<div class="row-sub">本机固件 · 导出 · 清理 · 接口缓存</div></div>' +
          '<span class="row-val">›</span></div>' +
        '<div class="list-row" data-act="nav" data-route="settings-update"><div><div>下载与更新</div>' +
          '<div class="row-sub">v' + APP_VER + ' · 仅 Wi-Fi ' + (wifi ? '已开' : '已关') + ' · 日志 ' + logCount + ' 条</div></div>' +
          '<span class="row-val">›</span></div>' +
        '<div class="list-row" data-act="nav" data-route="settings-general"><div><div>语言与翻译</div>' +
          '<div class="row-sub">简体中文 · 自动翻译 ' + (auto ? '开' : '关') + '</div></div>' +
          '<span class="row-val">›</span></div>' +
        '<div class="list-row" data-act="nav" data-route="settings-about"><div><div>关于与支持</div>' +
          '<div class="row-sub">版本 · 公告 · 隐私 · 反馈</div></div>' +
          '<span class="row-val">›</span></div>' +
      '</div>' +
      '<div class="group">' +
        '<div class="list-row"><div><div>免费声明</div>' +
          '<div class="row-sub">本应用是免费固件工具，所有功能开放使用，不存在任何强制付费项目。</div></div></div>' +
        '<div class="list-row"><div><div>禁止售卖</div>' +
          '<div class="row-sub">任何付费出售本应用的行为均属盗版。</div></div></div>' +
        '<div class="list-row"><div>官方抖音号</div><span class="row-val">Whitesmith</span></div>' +
        '<div class="list-row"><div>抖音 ID</div>' +
          '<button type="button" class="lib-burn" data-act="copy-douyin">46237530700 · 复制</button></div>' +
        '<div class="list-row"><div class="row-sub">官方渠道仅以上述抖音号为准，官方不会私下索要费用。</div></div>' +
      '</div>';
    paintMineBadge();
    paintMsgBadge();
    refreshMe();
  }

  function openAdminPanel() {
    var a = authGet();
    if (!a || !a.token) { Native.toast('先登录玩家账号'); return; }
    ufwAuthPost('adm-ticket', { token: a.token }).then(function (d) {
      if (!d || !d.url) { Native.toast((d && d.error) || '打开失败，稍后再试'); return; }
      try { Native.open(d.url); } catch (e) { Native.toast('当前版本打不开网页'); }
    }).catch(function () { Native.toast('网络不好，稍后再试'); });
  }

  function refreshMe() {
    var a = authGet();
    if (!a || !a.token) return;
    ufwAuthPost('me', { token: a.token }).then(function (d) {
      var cur = authGet();
      if (!cur || !cur.token || !d || !d.user) return;
      var before = JSON.stringify((cur.user && cur.user.adm) || null);
      var after = JSON.stringify((d.user && d.user.adm) || null);
      authSet(cur.token, d.user);
      if (before !== after && current().name === 'mine') renderMine(cur.token);
    }).catch(function () { });
  }

  function paintMineBadge() {
    var el = document.getElementById('mineFwBadge');
    var a = authGet() || {};
    if (!el || !a.token) return;
    ufwPost('/inbox', { token: a.token }).then(function (d) {
      var el2 = document.getElementById('mineFwBadge');
      if (!el2) return;
      var unread = (d && d.unread) || 0;
      el2.innerHTML = unread
        ? '<span class="badge-count hot">' + unread + '</span><span class="row-val">›</span>'
        : '<span class="row-val">›</span>';
    }).catch(function () { });
  }

  function fmtWhen(ts) {
    var d = new Date(ts || 0), p2 = function (n) { return n < 10 ? '0' + n : '' + n; };
    return p2(d.getMonth() + 1) + '-' + p2(d.getDate()) + ' ' + p2(d.getHours()) + ':' + p2(d.getMinutes());
  }

  function paintMsgBadge() {
    var el = document.getElementById('mineMsgBadge');
    var a = authGet() || {};
    if (!el || !a.token) return;
    ufwAuthPost('msgs', { token: a.token }).then(function (d) {
      var el2 = document.getElementById('mineMsgBadge');
      if (!el2) return;
      var un = (d && d.unread) || 0;
      el2.innerHTML = un
        ? '<span class="badge-count hot">' + un + '</span><span class="row-val">›</span>'
        : '<span class="row-val">›</span>';
    }).catch(function () { });
  }

  function renderMsgs(token) {
    view.innerHTML = subbar('消息', '') + '<div class="group" id="msgsBox">' + loadingRow('读取消息') + '</div>';
    var a = authGet();
    if (!a || !a.token) {
      document.getElementById('msgsBox').innerHTML =
        '<div class="list-row"><div><div>先登录玩家账号</div><div class="row-sub">登录后能看到站长的通知</div></div></div>';
      return;
    }
    ufwAuthPost('msgs', { token: a.token }).then(function (d) {
      var box = document.getElementById('msgsBox');
      if (!box) return;
      var list = (d && d.list) || [];
      if (!list.length) {
        box.innerHTML = '<div class="list-row"><div><div>还没有消息</div>' +
          '<div class="row-sub">固件通过审核、被驳回、被下架都会在这里通知</div></div></div>';
        return;
      }
      box.innerHTML = list.map(function (m) {
        return '<div class="list-row"><div><div>' + esc(m.title || '通知') + '</div>' +
          '<div class="row-sub">' + esc(m.body || '') + '</div>' +
          '<div class="row-sub">' + fmtWhen(m.ts) + (m.read ? '' : ' · 未读') + '</div></div></div>';
      }).join('') +
        '<div class="list-row" id="msgsClear" style="justify-content:center"><span style="color:#0a84ff">清空已读消息</span></div>' +
        '<div class="list-row" style="justify-content:center"><span class="row-sub" style="color:#8a8a8e">已读的消息 3 天后自动清除</span></div>';
      ufwAuthPost('msgs-read', { token: a.token }).catch(function () { });
      var clr = document.getElementById('msgsClear');
      if (clr) clr.addEventListener('click', function () {
        if (clr.dataset.busy) return;
        clr.dataset.busy = '1';
        clr.style.opacity = '0.45';
        ufwAuthPost('msgs-read', { token: a.token }).catch(function () { }).then(function () {
          return ufwAuthPost('msgs-clear', { token: a.token });
        }).then(function (r) {
          Native.toast('已清空 ' + ((r && r.removed) || 0) + ' 条已读消息');
          renderMsgs(token);
        }).catch(function () {
          clr.dataset.busy = '';
          clr.style.opacity = '1';
          Native.toast('清空失败，检查网络后再试');
        });
      });
      var bd = document.getElementById('mineMsgBadge');
      if (bd) bd.innerHTML = '<span class="row-val">›</span>';
    }).catch(function () {
      var box = document.getElementById('msgsBox');
      if (box) box.innerHTML = '<div class="list-row"><div><div>读取失败</div><div class="row-sub">连上网络后返回重试</div></div></div>';
    });
  }

  function renderSettingsStorage(token) {
    view.innerHTML = subbar('存储管理', '') +
      '<div class="group">' +
        '<div class="list-row" data-act="nav" data-route="local-fw"><div><div>本机固件</div>' +
          '<div class="row-sub" id="stLibSub">读取中</div></div>' +
          '<span class="row-val" id="stLibVal"></span></div>' +
        '<div class="list-row" data-act="lib-export"><div><div>导出全部固件</div>' +
          '<div class="row-sub">打包成 zip，存到手机的下载目录</div></div>' +
          '<span class="row-val">›</span></div>' +
        '<div class="list-row" data-act="lib-clean"><div><div>清理未用固件</div>' +
          '<div class="row-sub">30 天没烧过、没模拟过的包</div></div>' +
          '<span class="row-val">›</span></div>' +
        '<div class="list-row" data-act="mine" data-key="clear-cache"><div><div>接口缓存</div>' +
          '<div class="row-sub">分类与固件详情的本地数据</div></div>' +
          '<span class="row-val" id="stCacheVal">…</span></div>' +
      '</div>' +
      '<p class="set-note">固件只存在本机，删掉就没了。清理前会先弹确认，写明几个、释放多少。</p>';
    paintMineStats();
  }

  function renderSettingsUpdate(token) {
    var wifi = localStorage.getItem('m5:wifiOnly') !== '0';
    var logCount = flashLogs().length;
    view.innerHTML = subbar('下载与更新', '') +
      '<div class="group">' +
        '<div class="list-row" data-act="check-update"><div><div>检查更新</div>' +
          '<div class="row-sub" id="stUpdSub">当前 v' + APP_VER + '</div></div>' +
          '<span class="row-val" id="stUpdVal">检查</span></div>' +
        '<div class="list-row" data-act="toggle-wifi"><div><div>仅 Wi-Fi 下载固件</div>' +
          '<div class="row-sub">移动网络下不下载固件包，省流量</div></div>' +
          '<span class="switch' + (wifi ? ' on' : '') + '"><i></i></span></div>' +
        '<div class="list-row" onclick="window.__m5dl()"><div><div>打开下载页</div>' +
          '<div class="row-sub" id="dlSub">用系统浏览器直接下载最新安装包</div></div>' +
          '<span class="row-val">›</span></div>' +
        '<div class="list-row" data-act="nav" data-route="logs"><div><div>烧录记录与日志</div>' +
          '<div class="row-sub">最近 ' + logCount + ' 次，可复制排障</div></div>' +
          '<span class="row-val">›</span></div>' +
      '</div>' +
      '<div class="row-caption">固件更新提醒</div>' +
      '<div id="updCard" style="display:none"></div>' +
      '<div class="group" id="updGroup" style="display:none"></div>' +
      '<p class="set-note">更新检查走自建服务器，只比版本号，不上传设备信息。</p>';
    refreshUpdates();
  }

  function renderSettingsGeneral(token) {
    var auto = localStorage.getItem('m5:autoZh') === '1';
    view.innerHTML = subbar('语言与翻译', '') +
      '<div class="row-caption">语言</div>' +
      '<div class="group">' +
        '<div class="list-row"><div><div>界面语言</div>' +
          '<div class="row-sub">简体中文，跟随系统字形渲染</div></div>' +
          '<span class="row-val">中文</span></div>' +
        '<div class="list-row" data-act="toggle-zh"><div><div>自动翻译固件介绍</div>' +
          '<div class="row-sub">打开详情页时直接显示中文</div></div>' +
          '<span class="switch' + (auto ? ' on' : '') + '"><i></i></span></div>' +
      '</div>';
  }

  function renderSettingsAbout(token) {
    view.innerHTML = subbar('关于与支持', '') +
      '<div class="group">' +
        '<div class="list-row"><div><div>本机编号</div><div class="row-sub">装的是第几台，报修时报这个号</div></div><span class="row-val" id="devNoVal">读取中…</span></div>' +
        '<div class="list-row"><div>本机机型</div><span class="row-val" id="devModelVal">读取中…</span></div>' +
        '<div class="list-row"><div>版本</div><span class="row-val">v' + APP_VER + '</span></div>' +
        '<div class="list-row"><div>数据来源</div><span class="row-val">burner.m5stack.com</span></div>' +
        '<div class="list-row"><div>烧录引擎</div><span class="row-val">ESP32-S3 · 真机已验证</span></div>' +
      '</div>' +
      '<div class="group">' +
        '<div class="list-row" data-act="nav" data-route="notice"><div><div>公告</div>' +
          '<div class="row-sub">开群公告、群二维码</div></div>' +
          '<span class="row-val">›</span></div>' +
        '<div class="list-row" data-act="nav" data-route="privacy"><div><div>隐私政策</div>' +
          '<div class="row-sub">收集哪些信息、用于什么、保存多久</div></div>' +
          '<span class="row-val">›</span></div>' +
        '<div class="list-row" data-act="feedback"><div><div>问题反馈</div>' +
          '<div class="row-sub">烧录失败、连不上设备、体验建议</div></div>' +
          '<span class="row-val">›</span></div>' +
      '</div>';
    loadDeviceNo();
  }

  /* 本机编号：向站点登记，取回「第 N 号」并缓存，离线也能显示 */
  function loadDeviceNo() {
    var el = document.getElementById('devNoVal');
    var em = document.getElementById('devModelVal');
    var did = '';
    try { did = String((Native && Native.did && Native.did()) || localStorage.getItem('m5:did') || ''); } catch (e) { did = localStorage.getItem('m5:did') || ''; }
    if (did) { try { localStorage.setItem('m5:did', did); } catch (e) { } }
    var cNo = localStorage.getItem('m5:devNo') || '';
    var cModel = localStorage.getItem('m5:devModel') || '';
    if (el && cNo && Number(cNo) > 0) el.textContent = '第 ' + cNo + ' 号';
    if (em && cModel) em.textContent = cModel;
    if (!did) {
      if (el && !cNo) el.textContent = '待联网分配';
      if (em && !cModel) em.textContent = '未获取';
      return;
    }
    var ua = navigator.userAgent || '';
    var mm = ua.match(/Android[^;]*;\s*([^;)]+?)(?:\s+Build|\s+MIUI|\s+Redmi|;|\))/i);
    var guessModel = mm ? mm[1].trim() : '';
    var guessBrand = /Xiaomi|Redmi|POCO|MI /i.test(ua) ? 'Xiaomi' : (/HUAWEI|HONOR/i.test(ua) ? 'HUAWEI' : (/OPPO|realme/i.test(ua) ? 'OPPO' : (/vivo|iQOO/i.test(ua) ? 'vivo' : 'Android')));
    var q = 'https://your-server.example.com/m5/app/me?did=' + encodeURIComponent(did) +
      '&brand=' + encodeURIComponent(guessBrand) + '&model=' + encodeURIComponent(guessModel) +
      '&vn=' + encodeURIComponent(APP_VER) + '&vc=' + encodeURIComponent(String(typeof VC !== 'undefined' ? VC : 0));
    callNative('get', q).then(function (r) {
      var d = (r && r.data) || {};
      var no = Number(d.no || 0);
      var model = ((d.brand || '') + ' ' + (d.model || '')).trim() || cModel || guessModel || '未获取';
      if (no > 0) {
        localStorage.setItem('m5:devNo', String(no));
        localStorage.setItem('m5:devModel', model);
        var a = document.getElementById('devNoVal');
        var b = document.getElementById('devModelVal');
        if (a) a.textContent = '第 ' + no + ' 号';
        if (b) b.textContent = model;
      } else {
        var a2 = document.getElementById('devNoVal');
        var b2 = document.getElementById('devModelVal');
        if (a2 && !cNo) a2.textContent = '未分配（稍后重进）';
        if (b2) b2.textContent = model;
      }
    }).catch(function (e) {
      var a = document.getElementById('devNoVal');
      var b = document.getElementById('devModelVal');
      if (a && !cNo) a.textContent = '离线·待重试';
      if (b) b.textContent = cModel || guessModel || '未获取';
    });
  }

  var LAUNCHER_WIKI = 'https://your-server.example.com/m5/launcher-cn';
  var LAUNCHER_ID = '2121272116017840130';
  var MW_FW = {
    url: 'https://your-server.example.com/m5admin/m5/files/Launcher-cn-cardputer-adv-v13.bin?from=app',
    name: 'Launcher-cn-cardputer-adv-v13.bin',
    title: 'M5Launcher 汉化版',
    version: '3.0.0-cn'
  };
  var mwBusy = false;

  /* ---------------- 局域网联动（原生桥） ---------------- */
  var lanState = {
    ip: localStorage.getItem('m5:lanIp') || '',
    user: localStorage.getItem('m5:lanUser') || 'admin',
    pass: localStorage.getItem('m5:lanPass') || 'launcher',
    conn: null,
    files: null,
    local: null,
    parts: null,
    tab: 'link',
    localLoading: false,
    log: [],
    msg: '',
    busy: false,
    pct: -1,
    pushName: ''
  };

  window.__lanProgress = function (id, pct) {
    lanState.pct = pct;
    var el = document.querySelector('[data-lan-progress]');
    if (el) el.textContent = '推送中 ' + pct + '%（' + lanState.pushName + '）';
  };

  function lanCall(method, args) {
    return new Promise(function (resolve, reject) {
      var id = 'l' + ++seq;
      pending.set(id, {
        resolve: function (o) { resolve(o && o.data !== undefined ? o.data : o); },
        reject: reject
      });
      try {
        if (!window.LanBridge) throw new Error('当前版本缺少联动桥');
        var payload = JSON.stringify(args || {});
        LanBridge.call(method, payload, id);
      } catch (e) {
        pending.delete(id);
        reject(e);
      }
    });
  }

  function lanHeartbeat() {
    try {
      if (window.LanBridge && LanBridge.ping) LanBridge.ping();
    } catch (e) { }
  }

  document.addEventListener('visibilitychange', function () {
    if (!document.hidden) lanHeartbeat();
  });
  setTimeout(lanHeartbeat, 600);

  function lanSimulate(path) {
    lanReport('simulate', String(path || '').split('/').pop());
    try {
      Native.simulateFirmware(path);
    } catch (e) { }
  }

  function lanAttest(path) {
    if (!path || !window.LanBridge) return Promise.reject(new Error('当前版本不支持烧录凭证上报'));
    return lanCall('attestBurn', { path: path, url: UFW_BASE + '/userfw/attest' });
  }

  function lanReport(act, target) {
    try {
      if (window.LanBridge && LanBridge.report) LanBridge.report(String(act || ''), String(target || ''));
    } catch (e) { }
  }

  function lanNote(text) {
    var t = new Date();
    var hh = ('0' + t.getHours()).slice(-2) + ':' + ('0' + t.getMinutes()).slice(-2);
    lanState.log.unshift(hh + '  ' + text);
    if (lanState.log.length > 6) lanState.log.pop();
  }

  function lanPaint() {
    if (current().name === 'lanlink') render();
  }

  function lanSaveInputs() {
    var a = document.getElementById('lanIp');
    var b = document.getElementById('lanUser');
    var c = document.getElementById('lanPass');
    if (a) lanState.ip = a.value.trim();
    if (b) lanState.user = b.value.trim() || 'admin';
    if (c) lanState.pass = c.value;
    localStorage.setItem('m5:lanIp', lanState.ip);
    localStorage.setItem('m5:lanUser', lanState.user);
    localStorage.setItem('m5:lanPass', lanState.pass);
  }

  function lanConnect() {
    lanSaveInputs();
    if (!lanState.ip) { Native.toast('先填设备地址'); return; }
    lanState.busy = true;
    lanState.msg = '正在连接 ' + lanState.ip + ' …';
    lanPaint();
    lanCall('connect', { ip: lanState.ip, user: lanState.user, pass: lanState.pass }).then(function (d) {
      lanState.conn = d;
      lanState.busy = false;
      lanState.msg = d.online ? (d.auth ? '已连接' : '网页密码不对，只能读基本信息') : (d.message || '连不上');
      if (d.online) lanNote('连接 ' + lanState.ip + (d.auth ? '' : '（未认证）'));
      if (d.online) lanReport('lan_connect', lanState.ip);
      if (d.online) {
        return Promise.all([lanListFiles(), lanLoadLocal()]);
      }
    }).catch(function (e) {
      lanState.conn = { online: false };
      lanState.busy = false;
      lanState.msg = e.message || '连不上';
    }).then(function () { lanPaint(); });
  }

  function lanListFiles(folder) {
    return lanCall('listFiles', { ip: lanState.ip, folder: folder || '/' }).then(function (d) {
      lanState.files = d.files || [];
    }).catch(function (e) { lanState.msg = e.message || '读文件列表失败'; });
  }

  function lanLoadLocal() {
    return nativeApi('localFwList', []).then(function (d) {
      lanState.local = ((d && d.files) || []).filter(function (f) { return f.size >= 1024; });
    }).catch(function () { lanState.local = []; });
  }

  function lanTabBtn(id, label, count) {
    var on = lanState.tab === id;
    return '<button type="button" class="lan-tab' + (on ? ' on' : '') +
      '" data-act="lan-tab" data-tab="' + id + '">' + label +
      (count ? '<span class="lan-count">' + count + '</span>' : '') + '</button>';
  }

  function lanConsoleRow(title, sub, btnLabel, act, attrs) {
    return '<div class="lan-row"><div class="lan-row-main"><div class="lan-row-t">' + title + '</div>' +
      (sub ? '<div class="lan-row-s">' + sub + '</div>' : '') + '</div>' +
      (btnLabel ? '<button type="button" class="lan-btn" data-act="' + act + '" ' + (attrs || '') + '>' + btnLabel + '</button>' : '') +
      '</div>';
  }

  function renderLanLink(token) {
    if (!lanState.local && !lanState.localLoading) {
      lanState.localLoading = true;
      lanLoadLocal().then(function () {
        lanState.localLoading = false;
        lanPaint();
      });
    }
    var c = lanState.conn;
    var online = !!(c && c.online);
    var sd = (c && c.sd) || {};
    var apps = (c && c.apps) || [];
    var files = lanState.files;
    var local = lanState.local;
    var parts = lanState.parts;

    function cell(label, value) {
      return '<div class="lan-cell"><div class="lan-cell-k">' + label + '</div>' +
        '<div class="lan-cell-v">' + value + '</div></div>';
    }

    var status = '<div class="group lan-stat">' +
      cell('状态', '<span class="lan-dot' + (online ? ' on' : '') + '"></span>' + (online ? '已连接' : '未连接')) +
      cell('版本', online ? esc(c.version || '—') : '—') +
      cell('SD 剩余', online ? esc(sd.free || '—') : '—') +
      cell('系统', online ? apps.length : '—') +
      '</div>';

    var tabs = ['link', 'sys', 'files', 'push', 'part'].map(function (id) {
      var label = { link: '链路', sys: '系统', files: '文件', push: '推送', part: '分区' }[id];
      return '<button type="button" class="' + (lanState.tab === id ? 'active' : '') +
        '" data-act="lan-tab" data-tab="' + id + '">' + label + '</button>';
    }).join('');

    function vrow(title, sub, value) {
      return '<div class="list-row"><div><div>' + title + '</div>' +
        (sub ? '<div class="row-sub">' + sub + '</div>' : '') + '</div>' +
        '<span class="row-val">' + value + '</span></div>';
    }

    function row(title, sub, btn, act, attrs) {
      return '<div class="list-row"><div><div>' + title + '</div>' +
        (sub ? '<div class="row-sub">' + sub + '</div>' : '') + '</div>' +
        (btn ? '<button type="button" class="lan-mini" data-act="' + act + '" ' + (attrs || '') + '>' + btn + '</button>' : '') +
        '</div>';
    }

    var body = '';
    if (lanState.tab === 'link') {
      body = '<div class="list-row lan-input-row"><div style="width:100%">' +
          '<div class="row-sub" style="margin:0 0 6px">设备地址</div>' +
          '<input id="lanIp" class="lan-input" inputmode="decimal" autocapitalize="off" autocorrect="off" ' +
          'placeholder="192.168.1.23" value="' + esc(lanState.ip) + '"></div></div>' +
        '<div class="list-row lan-input-row"><div style="width:100%">' +
          '<div class="row-sub" style="margin:0 0 6px">网页账号</div>' +
          '<div style="display:flex;gap:8px">' +
            '<input id="lanUser" class="lan-input" autocapitalize="off" autocorrect="off" placeholder="admin" value="' + esc(lanState.user) + '">' +
            '<input id="lanPass" class="lan-input" autocomplete="password" autocapitalize="off" autocorrect="off" placeholder="launcher" value="' + esc(lanState.pass) + '">' +
          '</div></div></div>' +
        row('后台自检', '连统计服务，判断上报能不能发出去', '检测', 'lan-diag', '') +
        vrow('响应', '设备网页服务 /ping', online ? '正常' : '—') +
        vrow('登录', '账号密码换会话', online ? (c.auth ? '已认证' : '未通过') : '—') +
        vrow('使用量', 'SD 卡占用', (function () {
          var used = Number(sd.usedBytes || 0), total = Number(sd.totalBytes || 0);
          var pct = total > 0 ? Math.min(100, Math.round(used * 100 / total)) : 0;
          return esc(sd.used || '—') + ' / ' + esc(sd.total || '—') + ' · ' + pct + '%';
        })());
      if (lanState.log.length) {
        body += '<div class="list-row"><div style="width:100%"><div class="row-sub" style="margin:0 0 6px">最近动作</div>' +
          lanState.log.map(function (l) { return '<div class="lan-logline">' + esc(l) + '</div>'; }).join('') +
          '</div></div>';
      }
    } else if (lanState.tab === 'sys') {
      if (!online) body = '<div class="list-row"><div class="row-sub">先连接设备</div></div>';
      else if (!apps.length) body = '<div class="list-row"><div class="row-sub">设备还没装应用</div></div>';
      else {
        for (var i = 0; i < apps.length; i++) {
          var a = apps[i];
          body += row(esc(a.name || a.label), '分区 ' + esc(a.label || ''), '启动', 'lan-boot',
            'data-label="' + esc(a.label || '') + '"');
        }
      }
    } else if (lanState.tab === 'files') {
      if (!online) body = '<div class="list-row"><div class="row-sub">先连接设备</div></div>';
      else if (!files) body = '<div class="list-row"><div class="row-sub">点右下角刷新读取</div></div>';
      else if (!files.length) body = '<div class="list-row"><div class="row-sub">卡根目录没有文件</div></div>';
      else {
        for (var j = 0; j < files.length; j++) {
          var f = files[j];
          body += row(esc(f.name), f.dir ? '文件夹' : esc(f.size || ''), f.dir ? '' : '删除', 'lan-del',
            'data-name="' + esc(f.name) + '"');
        }
      }
    } else if (lanState.tab === 'push') {
      if (lanState.pct >= 0) {
        body += '<div class="list-row"><div style="width:100%">' +
          '<div class="row-sub" style="margin:0 0 6px">推送中 ' + lanState.pct + '% · ' + esc(lanState.pushName) + '</div>' +
          '<div class="lan-bar"><div class="lan-bar-fill" style="width:' + lanState.pct + '%"></div></div></div></div>';
      }
      if (!local) body = '<div class="list-row"><div class="row-sub">正在读本机固件…</div></div>';
      else if (!local.length) body = '<div class="list-row"><div class="row-sub">本机还没下载固件，去首页「本机固件」里先下一个</div></div>';
      else {
        for (var k = 0; k < local.length; k++) {
          var lf = local[k];
          var lfName = lf.name || lf.file;
          body += '<div class="list-row">' +
            '<div class="lib-thumb" aria-hidden="true">' +
              (lf.cover
                ? '<img loading="lazy" src="' + esc(lf.cover) + '" alt="" onerror="this.remove()" />'
                : '<span>' + esc(initials(lfName)) + '</span>') +
            '</div>' +
            '<div style="flex:1;min-width:0"><div>' + esc(lfName) + '</div>' +
              '<div class="row-sub">' + fmtSize(lf.size) + (lf.version ? ' · v' + esc(lf.version) : '') + '</div></div>' +
            '<button type="button" class="lan-mini" data-act="lan-push" ' +
              'data-path="' + esc(lf.path || '') + '" data-name="' + esc(lf.file || '') + '">推送</button>' +
            '</div>';
        }
      }
    } else if (lanState.tab === 'part') {
      if (!parts) body = '<div class="list-row"><div class="row-sub">' + (online ? '点右下角刷新读取分区表' : '先连接设备') + '</div></div>';
      else {
        var ents = parts.entries || [];
        for (var pi = 0; pi < ents.length; pi++) {
          var pe = ents[pi];
          body += '<div class="list-row"><div><div>' + esc(pe.label || '') +
            (pe.running ? ' <span class="lan-flag">运行中</span>' : '') +
            (pe.protected ? ' <span class="lan-flag dim">受保护</span>' : '') + '</div>' +
            '<div class="row-sub">' + esc(pe.typeName || pe.type || '') + ' · ' +
            (pe.size ? Math.round(Number(pe.size) / 1024) + ' KB' : '') +
            (pe.appName ? ' · ' + esc(pe.appName) : '') + '</div></div></div>';
        }
      }
    }

    var hints = {
      link: '设备 IP 每次开关机可能变，重连前先看设备屏幕上 WUI 那行的地址。',
      sys: '启动会切到对应 OTA 分区并重启设备，当前会话随后断开。',
      files: '删除不可恢复，别删正在用的固件和脚本。',
      push: '推送只是把 .bin 写进 SD 卡；装进分区要在设备菜单里确认。',
      part: '分区表只读，改分区请在设备端做。'
    };

    view.innerHTML = subbar('设备联动', '') +
      '<div class="lan-wrap">' + status +
      '<div class="segmented lan-seg">' + tabs + '</div>' +
      '<div class="group lan-panel">' +
        '<div class="lan-scroll">' + body + '</div>' +
        '<div class="row-sub lan-hint">' + esc(hints[lanState.tab] || '') + '</div>' +
      '</div>' +
      '<div class="lan-foot">' +
        '<button type="button" class="lib-burn primary" data-act="lan-connect">' +
          (lanState.busy ? '连接中…' : (online ? '重新连接' : '连接')) + '</button>' +
        '<button type="button" class="lib-burn" data-act="lan-open">设备网页</button>' +
        '<button type="button" class="lib-burn" data-act="lan-refresh">刷新</button>' +
        '<button type="button" class="lib-burn danger" data-act="lan-reboot">重启</button>' +
      '</div></div>';
  }

  function renderLauncher(token) {
    function step(no, title, hint) {
      return '<div class="lnch-step"><span class="lnch-no">' + no + '</span>' +
        '<div class="lnch-txt"><div class="lnch-t">' + title + '</div>' +
        '<div class="lnch-d">' + hint + '</div></div></div>';
    }
    function item(title, hint) {
      return '<div class="lnch-item"><span class="lnch-t">' + title + '</span>' +
        '<span class="lnch-d">' + hint + '</span></div>';
    }
    view.innerHTML = subbar('M5Launcher', '') +
      '<div class="lnch">' +
        '<div class="lnch-hero">' +
          '<div class="lnch-title">M5Launcher 汉化版<span class="lnch-ver">v3.0.0-cn</span></div>' +
          '<div class="lnch-sub">Cardputer ADV 全中文版：主菜单、设置、分区、网页管理都是中文，默认白底黑字。'
          + '点下面直接下载并烧进设备，之后把 .bin 放 SD 卡就能挑着启动。</div>' +
          '<div class="lnch-btns">' +
            '<button type="button" class="lnch-primary" data-act="mw-burn">下载并烧录</button>' +
            '<button type="button" class="lnch-ghost" data-act="open-url" data-url="' + LAUNCHER_WIKI + '">Wiki ›</button>' +
          '</div>' +
        '</div>' +
        '<div class="lnch-cap">三步上手</div>' +
        '<div class="lnch-card">' +
          step('1', '烧进 Launcher', '点「下载并烧录」，固件从本站直下，USB 授权后自动写入') +
          step('2', '固件放进 SD 卡', '.bin 拷到卡根目录，一个文件一个系统') +
          step('3', '开机 3 秒内按回车', '上下键选，回车；第一项是安装') +
        '</div>' +
        '<div class="lnch-cap">装好之后</div>' +
        '<div class="lnch-card">' +
          item('OTA 无线下载', '设备连 Wi-Fi，菜单里直接拉固件') +
          item('WUI 网页管理', '浏览器打开设备地址读写 SD 卡') +
          item('USB 管理', '数据线连电脑直接改卡里文件') +
        '</div>' +
        '<div class="lnch-cap">局域网联动</div>' +
        '<div class="lnch-card lnch-link" data-act="nav" data-route="lanlink">' +
          '<div class="lnch-item">' +
            '<span class="lnch-t">设备联动</span>' +
            '<span class="lnch-d">' +
              (lanState.conn && lanState.conn.online
                ? '已连接 ' + esc(lanState.ip) + ' · Launcher ' + esc(lanState.conn.version || '未知')
                : '读状态 · 启系统 · 推固件 · 重启') +
            '</span>' +
            '<span class="lnch-arrow">›</span>' +
          '</div>' +
        '</div>' +
      '</div>';
  }

  function refreshUpdates() {
    var box = document.getElementById('updGroup');
    if (!box) return;
    var list = flashReco();
    if (!list.length) { box.style.display = 'none'; return; }
    box.style.display = '';
    var head = '<div class="list-row"><div><div>固件更新</div>' +
      '<div class="row-sub">记录你烧过的固件，社区发新版时提示</div></div></div>';
    box.innerHTML = head + list.map(function (r, i) {
      return '<div class="list-row"><div><div>' + esc(r.name) + '</div>' +
        '<div class="row-sub" data-sub="' + i + '">本机 ' + esc(r.ver || '未知版本') + ' · 检查中…</div></div>' +
        '<span class="row-val" data-tag="' + i + '">…</span></div>';
    }).join('');
    list.forEach(function (r, i) {
      api('/firmwares/' + encodeURIComponent(r.id)).then(function (fw) {
        if (document.getElementById('updGroup') !== box) return;
        var live = (fw && fw.currentVersion && fw.currentVersion.versionName) || '';
        var sub = box.querySelector('[data-sub="' + i + '"]');
        var tag = box.querySelector('[data-tag="' + i + '"]');
        if (sub) sub.textContent = '本机 ' + (r.ver || '未知') + ' · 线上 ' + (live || '未知');
        if (tag) {
          if (live && r.ver && live !== r.ver) {
            tag.innerHTML = '<button class="lib-burn" data-act="fw" data-id="' + esc(r.id) + '">有新版本 ›</button>';
          } else {
            tag.textContent = live && r.ver ? '已是最新' : '—';
          }
        }
      }).catch(function () {
        var sub = box.querySelector('[data-sub="' + i + '"]');
        if (sub) sub.textContent = '本机 ' + (r.ver || '未知') + ' · 检查失败';
      });
    });
  }

  function logTime(ts) {
    var d = new Date(Number(ts) || 0);
    function p(n) { return (n < 10 ? '0' : '') + n; }
    return p(d.getMonth() + 1) + '/' + p(d.getDate()) + ' ' + p(d.getHours()) + ':' + p(d.getMinutes());
  }

  function renderLogs(token) {
    var recs = flashLogs();
    var body = recs.length ? recs.map(function (r, i) {
      return '<div class="log-card">' +
        '<div class="log-head"><div style="min-width:0">' +
          '<div class="log-name">' + esc(r.name || '固件') + '</div>' +
          '<div class="log-sub">' + esc((r.ver ? 'v' + r.ver + ' · ' : '') + logTime(r.at)) + '</div></div>' +
        '<span class="log-tag ' + (r.status === 'error' ? 'err' : 'ok') + '">' +
          (r.status === 'error' ? '失败' : '完成') + '</span></div>' +
        '<div class="log-body">' + (r.log && r.log.length ? r.log.map(function (l) {
          return '<div>' + esc(l) + '</div>';
        }).join('') : '<div>（没有记录到日志）</div>') + '</div>' +
        '<div class="log-acts"><button class="lib-burn" data-act="log-copy" data-i="' + i + '">复制日志</button></div>' +
        '</div>';
    }).join('') : emptyState('还没有烧录记录', '烧一次固件，日志会留在这里');

    view.innerHTML = subbar('烧录记录', recs.length ? '<button class="link-btn" data-act="logs-clear">清空</button>' : '') +
      '<div class="log-wrap">' +
      (recs.length ? '<p class="log-lead">最近 ' + recs.length + ' 次，只留本机日志，不上传。出问题时把日志复制给我，比截图准。</p>' : '') +
      body + '</div>';
  }

  function paintMineStats() {
    var libVal = document.getElementById('stLibVal');
    var libSub = document.getElementById('stLibSub');
    var cacheVal = document.getElementById('stCacheVal');
    if (!libVal) return;
    nativeApi('localFwList', []).then(function (d) {
      var items = d.files || [];
      var bytes = 0;
      for (var i = 0; i < items.length; i++) bytes += Number(items[i].size || 0);
      libVal.textContent = items.length + ' 个';
      libSub.textContent = items.length ? '占用 ' + fmtSize(bytes) : '还没有下载或导入的固件';
    }).catch(function () { libSub.textContent = '读取失败'; });
    if (cacheVal) {
      nativeApi('storageStats', []).then(function (d) {
        cacheVal.textContent = fmtSize(d.cache || 0);
      }).catch(function () { cacheVal.textContent = '—'; });
    }
  }

  /* ---------------- 通用列表（网站式：筛选 + 卡片网格） ---------------- */
  var SORTS = [
    { key: 'LATEST', label: '最新' },
    { key: 'RECENTLY_UPDATED', label: '最近更新' },
    { key: 'MOST_DOWNLOADED', label: '下载最多' },
    { key: 'LOWEST_DOWNLOADS', label: '下载最少' },
    { key: 'MOST_LIKED', label: '点赞最多' }
  ];
  var catCache = {};
  var catCountsJob = null;

  function loadAdvTotal() {
    if (advTotal) return Promise.resolve(advTotal);
    return api('/firmwares?pageSize=1&pageNum=1&deviceId=' + ADV.id).then(function (r) {
      advTotal = r.total || 0;
      return advTotal;
    }).catch(function () { return advTotal; });
  }

  function loadCatCounts() {
    if (catCountsJob) return catCountsJob;
    if (catCache[ADV.id] && advTotal) return Promise.resolve(catCache[ADV.id]);
    catCountsJob = api('/firmware-categories').then(function (d) {
      var bag = {};
      var totalP = loadAdvTotal();
      var catsP = Promise.all((d.data || []).map(function (c) {
        return api('/firmwares?pageSize=1&pageNum=1&deviceId=' + ADV.id + '&categoryId=' + encodeURIComponent(c.categoryId))
          .then(function (r) { bag[c.categoryId] = r.total || 0; }).catch(function () { });
      }));
      return Promise.all([totalP, catsP]).then(function () {
        catCache[ADV.id] = bag; catCountsJob = null; return bag;
      });
    }).catch(function () { catCountsJob = null; return {}; });
    return catCountsJob;
  }

  function plainDesc(item) {
    var t = parseDesc(item.firmwareDescription) || '';
    return t.replace(/[#>*`_\-]+/g, ' ').replace(/https?:\/\/\S+/g, '').replace(/\s+/g, ' ').trim();
  }

  function dateShort(iso) {
    if (!iso) return '';
    var m = String(iso).match(/^(\d{4})-(\d{2})-(\d{2})/);
    return m ? (m[1] + '/' + m[2] + '/' + m[3]) : '';
  }

  function gridCard(item) {
    var cover = item.coverUrl
      ? '<img loading="lazy" src="' + esc(item.coverUrl) + '" alt="" />'
      : '<div class="grid-cover-empty">' + esc(initials(item.firmwareName)) + '</div>';
    var ver = (item.currentVersion && item.currentVersion.versionName) || '';
    var cat = catZh(item.categories && item.categories[0]);
    var author = (item.developer && item.developer.nickname) || item.developerName || '社区作者';
    var stat = item.statistics || {};
    var official = item.sourceType === 'OFFICIAL' ? '<span class="grid-badge official">官方</span>' : '';
    var catC = catClass(cat);
    return '<div class="grid-card' + (catC ? ' ' + catC : '') + '" data-act="fw" data-id="' + esc(item.firmwareId) + '">' +
      '<div class="grid-cover">' + cover + official +
        (ver ? '<span class="grid-ver">' + esc(ver) + '</span>' : '') + '</div>' +
      '<div class="grid-body">' +
        '<div class="grid-name">' + esc(item.firmwareName || '未命名固件') + '</div>' +
        '<div class="grid-cat' + (catC ? ' ' + catC : '') + '">' + esc(cat || '社区固件') + '</div>' +
        '<div class="grid-foot"><span class="grid-author">' + esc(author) + '</span>' +
          '<span class="grid-stats">' + icons.download + fmt(stat.downloadCount || 0) + '</span></div>' +
      '</div></div>';
  }

  var batchDownloadBusy = false;
  var batchDownloadSettled;

  function renderBatchDownload(token) {
    var storageKey = 'batch-download-v1';
    var queue = [];
    try { queue = JSON.parse(localStorage.getItem(storageKey) || '[]'); } catch (_) {}
    batchDownloadSettled = function () {
      if (active()) render();
    };
    var rows = [], selected = new Set(), cap = null, clicks = [], message = '', paused = true;
    function active() { return token === renderToken; }
    function save() { localStorage.setItem(storageKey, JSON.stringify(queue)); }
    function bind(id, fn) {
      var button = document.getElementById(id);
      if (button) button.onclick = fn;
    }
    function paint() {
      if (!active()) return;
      var item = queue[0];
      var controls = '<button class="btn" id="batchZip">导出本机固件 ZIP</button>';
      if (item) {
        controls += '<div class="flash-title">' + esc(item.name) + '</div>' +
          '<div class="flash-sub">' + esc(item.version) + ' · 剩余 ' + queue.length + ' 项</div>';
        if (batchDownloadBusy) controls += '<div class="flash-sub">正在处理…</div>';
        if (!paused) controls += '<button class="link-btn" id="batchPause">暂停</button>';
        if (paused && !batchDownloadBusy) controls += '<button class="btn" id="batchResume">继续下载</button>' +
          '<button class="link-btn" id="batchSkip">跳过当前项</button>';
        if (cap && !paused && !batchDownloadBusy) {
          controls += '<div class="flash-sub">' + esc(cap.instruction || '按顺序点击验证码') + '</div>' +
            '<div class="captcha-box" id="batchCaptcha"><img src="' + esc(cap.captchaImage) + '" alt="验证码">' +
            clicks.map(function (p, i) {
              return '<span class="captcha-pin" style="left:' + p.x / cap.width * 100 + '%;top:' +
                p.y / cap.height * 100 + '%">' + (i + 1) + '</span>';
            }).join('') + '</div><button class="link-btn" id="batchRefresh">换一张</button>' +
            '<button class="link-btn" id="batchUndo">撤销上次点击</button>';
        }
      } else {
        controls += '<div class="flash-sub">每项下载当前版本。</div>' +
          '<button class="btn" id="batchDownloadAll"' + (!rows.length || batchDownloadBusy ? ' disabled' : '') +
            '>下载全部' + (rows.length ? '（' + rows.length + ' 项）' : '') + '</button>' +
          '<button class="link-btn" id="batchAll">全选</button><button class="link-btn" id="batchNone">清空选择</button>' +
          '<button class="btn" id="batchStart"' + (!selected.size || batchDownloadBusy ? ' disabled' : '') +
            '>下载 ' + selected.size + ' 项</button>';
      }
      view.innerHTML = subbar('批量下载') + '<div class="flash-card" style="margin:16px">' + controls +
        (message ? '<div class="notice">' + esc(message) + '</div>' : '') + '</div>' +
        (!item ? '<div class="flash-card" style="margin:16px">' + rows.map(function (row, i) {
          return '<label style="display:flex;align-items:center;gap:10px;padding:10px 0"><input type="checkbox" data-batch-index="' + i +
            '"' + (selected.has(row.id) ? ' checked' : '') + '>' + esc(row.name) + ' · ' + esc(row.version) + '</label>';
        }).join('') + '</div>' : '');
      bind('batchZip', function () { Native.exportFirmwareZip(); });
      bind('batchPause', function () { paused = true; cap = null; paint(); });
      bind('batchResume', next);
      bind('batchSkip', function () { queue.shift(); save(); paint(); });
      bind('batchRefresh', next);
      bind('batchUndo', function () { clicks.pop(); paint(); });
      bind('batchAll', function () { rows.forEach(function (r) { selected.add(r.id); }); paint(); });
      bind('batchNone', function () { selected.clear(); paint(); });
      function startQueue(items) {
        if (batchDownloadBusy || !items.length) return;
        queue = items;
        selected.clear();
        save();
        next();
      }
      bind('batchDownloadAll', function () { startQueue(rows.slice()); });
      bind('batchStart', function () {
        startQueue(rows.filter(function (r) { return selected.has(r.id); }));
      });
      view.querySelectorAll('[data-batch-index]').forEach(function (el) {
        el.onchange = function () {
          var row = rows[Number(el.dataset.batchIndex)];
          if (el.checked) selected.add(row.id); else selected.delete(row.id);
          var start = document.getElementById('batchStart');
          start.textContent = '下载 ' + selected.size + ' 项';
          start.disabled = !selected.size || batchDownloadBusy;
        };
      });
      bind('batchCaptcha', function (event) {
        var rect = event.currentTarget.getBoundingClientRect();
        clicks.push({ x: Math.round((event.clientX - rect.left) / rect.width * cap.width),
          y: Math.round((event.clientY - rect.top) / rect.height * cap.height) });
        if (clicks.length === Number(cap.targetCount)) download(item);
        else paint();
      });
    }
    async function next() {
      if (!active() || batchDownloadBusy || !queue.length) return;
      batchDownloadBusy = true;
      paused = false;
      message = '';
      cap = null;
      clicks = [];
      paint();
      try {
        var local = await nativeApi('localFwList', []);
        var downloaded = new Set((local.files || []).filter(function (f) { return f.size >= 1024; })
          .map(function (f) { return f.firmwareId + '/' + f.version; }));
        while (!paused && active() && queue.length && downloaded.has(queue[0].id + '/' + queue[0].version)) {
          queue.shift();
          save();
        }
        if (paused || !active()) return;
        if (!queue.length) { message = '队列已完成'; return; }
        var item = queue[0];
        var challenge = await nativeApi('captchaStart', [item.id, item.versionId]);
        if (!challenge || !challenge.width || !challenge.height || !Number(challenge.targetCount)) {
          throw new Error('验证码返回不完整，请重试');
        }
        if (!paused && active()) cap = challenge;
      } catch (error) {
        paused = true;
        message = error.message || '验证码获取失败';
      } finally {
        batchDownloadBusy = false;
        if (active()) paint();
        else if (batchDownloadSettled) batchDownloadSettled();
      }
    }
    async function download(item) {
      if (wifiBlocked()) { paused = true; message = '已开启「仅 Wi-Fi 下载」，当前是移动网络'; return; }
      batchDownloadBusy = true;
      var challenge = cap;
      cap = null;
      paint();
      try {
        var result = await nativeApi('captchaVerify', [challenge.captchaToken, JSON.stringify(clicks)]);
        var ticket = result.captchaToken || result.burnToken || result.token;
        if (!ticket) throw new Error('验证未通过，请重新获取验证码');
        var file = await nativeApi('download', [item.id, item.versionId, ticket,
          item.id + '-' + item.versionId + '.bin']);
        await nativeApi('localFwMeta', [file.name, JSON.stringify({
          name: item.name, version: item.version, firmwareId: item.id, source: 'download'
        })]);
        lanReport('download', item.name);
        queue.shift();
        save();
        if (!queue.length) message = '队列已完成';
      } catch (error) {
        paused = true;
        message = error.message || '下载失败';
      } finally {
        batchDownloadBusy = false;
        if (active()) paint();
        else if (batchDownloadSettled) batchDownloadSettled();
      }
      if (!paused && active() && queue.length) next();
    }
    async function loadCatalog() {
      message = '正在读取社区固件…';
      paint();
      try {
        var seen = new Set();
        for (var page = 1; active(); page++) {
          var response = await api('/firmwares?pageSize=100&deviceId=' + ADV.id + '&pageNum=' + page);
          var entries = response.rows || [];
          var previousCount = seen.size;
          entries.forEach(function (entry) {
            var version = entry.currentVersion;
            if (!version || !version.versionId || seen.has(entry.firmwareId)) return;
            seen.add(entry.firmwareId);
            rows.push({ id: entry.firmwareId, name: entry.firmwareName,
              versionId: version.versionId, version: version.versionName });
          });
          if (seen.size === previousCount || seen.size >= Number(response.total || entries.length)) break;
        }
        message = rows.length ? '' : '暂无可下载的固件';
      } catch (error) { message = error.message || '社区目录读取失败'; }
      paint();
    }
    paint();
    loadCatalog();
  }

  function renderBrowse(token, route) {
    var tabMode = route.name === 'cats';
    var title = tabMode ? '固件' : (route.title || '固件列表');
    var PAGE = 30;
    var state = {
      sort: route.sort || (tabMode ? 'MOST_DOWNLOADED' : 'LATEST'),
      keyword: route.keyword || '',
      categoryId: route.categoryId || '',
      official: !!route.official
    };

    var searchBtn = '<button class="icon-btn" data-act="nav" data-route="search" aria-label="搜索">' + icons.search + '</button>';
    view.innerHTML =
      (tabMode
        ? ('<div class="tab-head"><span class="tab-title">固件</span>' + searchBtn + '</div>')
        : subbar(title, searchBtn)) +
      (tabMode ? '<button class="ufw-entry" data-act="nav" data-route="userfw">' +
        '<span class="ufw-entry-main"><b>玩家自建固件社区</b><i>玩家上传的固件，可直接烧录</i></span>' +
        '<span class="ufw-entry-go">›</span></button>' : '') +
      '<div class="cat-strip" id="catStrip"></div>' +
      '<div class="browse-row">' +
        '<button class="filter-chip" data-act="nav" data-route="batch-download">批量下载</button>' +
        '<button class="filter-chip' + (state.official ? ' on' : '') + '" id="bOfficial">只看官方</button>' +
        '<div class="browse-sort" id="bSort"></div>' +
      '</div>' +
      '<div class="fw-grid" id="browseList">' + loadingRow() + '</div>' +
      '<div class="list-tail" id="listTail"></div>';

    var box = document.getElementById('browseList');
    var tail = document.getElementById('listTail');
    var strip = document.getElementById('catStrip');
    var sortEl = document.getElementById('bSort');
    var rows = [];
    var total = 0;
    var page = 0;
    var loading = false;
    var observer = null;
    var cats = [];
    var mem = route._mem;
    if (mem) { rows = mem.rows || []; total = mem.total || 0; page = mem.page || 0; }

    function basePath() {
      var qs = ['pageSize=' + PAGE, 'sort=' + state.sort];
      qs.push('deviceId=' + ADV.id);
      if (state.categoryId) qs.push('categoryId=' + encodeURIComponent(state.categoryId));
      if (state.official) qs.push('isOnlyOfficial=true');
      if (state.keyword) qs.push('keyword=' + encodeURIComponent(state.keyword));
      return '/firmwares?' + qs.join('&') + '&pageNum=';
    }

    function paintSort() {
      var cur = SORTS.filter(function (x) { return x.key === state.sort; })[0] || SORTS[0];
      sortEl.innerHTML = '<button class="sort-btn" id="sortBtn">' + esc(cur.label) +
        '<svg viewBox="0 0 24 24" fill="currentColor"><path d="M7 10l5 5 5-5z"/></svg></button>' +
        '<div class="sort-menu" id="sortMenu" hidden>' +
        SORTS.map(function (x) {
          return '<div class="sort-item' + (x.key === state.sort ? ' on' : '') + '" data-sort="' + x.key + '">' + esc(x.label) + '</div>';
        }).join('') + '</div>';
      document.getElementById('sortBtn').addEventListener('click', function (e) {
        e.stopPropagation();
        var m = document.getElementById('sortMenu');
        m.hidden = !m.hidden;
      });
      Array.prototype.forEach.call(sortEl.querySelectorAll('[data-sort]'), function (el) {
        el.addEventListener('click', function (e) {
          e.stopPropagation();
          state.sort = el.getAttribute('data-sort');
          document.getElementById('sortMenu').hidden = true;
          paintSort();
          reset();
        });
      });
    }

    function paintCats() {
      if (!strip) return;
      var all = '<button class="cat-chip' + (!state.categoryId ? ' on' : '') + '" data-cat="">全部' +
        (advTotal ? '<i>' + advTotal + '</i>' : '') + '</button>';
      strip.innerHTML = all + cats.map(function (c) {
        return '<button class="cat-chip' + (state.categoryId === c.categoryId ? ' on' : '') +
          '" data-cat="' + esc(c.categoryId) + '">' + esc(catZh(c)) +
          (c.count ? '<i>' + c.count + '</i>' : '') + '</button>';
      }).join('');
      Array.prototype.forEach.call(strip.querySelectorAll('[data-cat]'), function (el) {
        el.addEventListener('click', function () {
          state.categoryId = el.getAttribute('data-cat');
          paintCats();
          reset();
        });
      });
    }

    function loadCats() {
      apiCache('/firmware-categories').then(function (d) {
        if (token === renderToken && d && d.data && !cats.length) { cats = d.data; paintCats(); }
      });
      api('/firmware-categories').then(function (d) {
        if (token !== renderToken) return;
        cats = d.data || [];
        paintCats();
        loadCatCounts().then(function (bag) {
          if (token !== renderToken) return;
          cats.forEach(function (c) { c.count = bag[c.categoryId] || 0; });
          paintCats();
        });
        loadAdvTotal().then(function () {
          if (token === renderToken) paintCats();
        });
      }).catch(function () { });
    }

    function paintRows() {
      if (token !== renderToken || !box) return;
      if (!rows.length) {
        box.className = 'fw-list';
        box.innerHTML = emptyState('该筛选下暂无固件', '换一个条件看看');
        tail.innerHTML = '';
          return;
      }
      box.className = 'fw-grid';
      box.innerHTML = rows.map(gridCard).join('');
    }

    function renderTail() {
      if (token !== renderToken || !tail) return;
      if (!rows.length) { tail.innerHTML = ''; return; }
      if (rows.length >= total) {
        tail.innerHTML = total ? '<div class="list-end">全部 ' + total + ' 个固件</div>' : '';
        if (observer) { observer.disconnect(); observer = null; }
        return;
      }
      tail.innerHTML = '<button class="btn ghost more-btn" data-act="browse-more">加载更多（' +
        rows.length + ' / ' + total + '）</button>';
      var btn = tail.querySelector('[data-act="browse-more"]');
      if (btn) btn.addEventListener('click', function () { loadPage(page + 1); });
      if (!observer && window.IntersectionObserver) {
        observer = new IntersectionObserver(function (entries) {
          if (entries.some(function (e) { return e.isIntersecting; })) loadPage(page + 1);
        }, { rootMargin: '300px 0px' });
        observer.observe(tail);
      }
    }

    function loadPage(n) {
      if (loading || token !== renderToken) return;
      if (n > 1 && rows.length >= total && total > 0) return;
      loading = true;
      if (n > 1 && tail) tail.innerHTML = '<div class="loading">加载中…</div>';
      api(basePath() + n).then(function (d) {
        loading = false;
        if (token !== renderToken) return;
        page = n;
        var incoming = d.rows || [];
        rows = rows.concat(incoming);
        total = d.total !== undefined ? d.total : rows.length;
        route._mem = { rows: rows, total: total, page: page };
        paintRows();
        renderTail();
        paintCats();
      }).catch(function () {
        loading = false;
        if (token !== renderToken) return;
        if (!rows.length && box) {
          box.className = 'fw-list';
          box.innerHTML = emptyState('加载失败', '请检查网络后重试');
          if (tail) tail.innerHTML = '';
        } else if (tail) {
          tail.innerHTML = '<button class="btn ghost more-btn">加载失败，点此重试</button>';
          tail.querySelector('button').addEventListener('click', function () { loadPage(page + 1); });
        }
      });
    }

    function reset() {
      if (observer) { observer.disconnect(); observer = null; }
      rows = []; total = 0; page = 0; loading = false;
      route._mem = null;
      route.sort = state.sort;
      route.categoryId = state.categoryId;
      route.official = state.official;
      route.keyword = state.keyword;
      box.className = 'fw-grid';
      box.innerHTML = loadingRow();
      tail.innerHTML = '';
      window.scrollTo(0, 0);
      loadPage(1);
    }

    document.getElementById('bOfficial').addEventListener('click', function (e) {
      state.official = !state.official;
      e.currentTarget.classList.toggle('on', state.official);
      reset();
    });
    document.addEventListener('click', function () {
      var m = document.getElementById('sortMenu');
      if (m) m.hidden = true;
    });

    paintSort();
    loadCats();
    if (rows.length) {          // 返回时先按原样铺出来，滚动位置才有内容可落
      box.className = 'fw-grid';
      paintRows();
      renderTail();
    } else {
      loadPage(1);
    }
  }

  /* ---------------- 固件详情 ---------------- */
  /* ---------------- 详情页翻译 ---------------- */
  var detailCtx = null;

  function trHash(str) {
    var h = 5381;
    for (var i = 0; i < str.length; i++) h = ((h << 5) + h + str.charCodeAt(i)) | 0;
    return String(h >>> 0);
  }

  function trCacheGet(id, raw) {
    try {
      var o = JSON.parse(localStorage.getItem('tr:' + id) || 'null');
      if (o && o.h === trHash(raw)) return o.zh;
    } catch (e) { }
    return '';
  }

  function trCacheSet(id, raw, zh) {
    try {
      localStorage.setItem('tr:' + id, JSON.stringify({ h: trHash(raw), zh: zh }));
    } catch (e) {
      try {
        Object.keys(localStorage).forEach(function (k) { if (k.indexOf('tr:') === 0) localStorage.removeItem(k); });
        localStorage.setItem('tr:' + id, JSON.stringify({ h: trHash(raw), zh: zh }));
      } catch (e2) { }
    }
  }

  /** 拆出需要翻译的英文片段：保留 markdown 结构、代码块，链接原样不译 */
  function trSplit(src) {
    var lines = String(src || '').replace(/\r\n/g, '\n').split('\n');
    var segs = [], rows = [], inCode = false;
    for (var i = 0; i < lines.length; i++) {
      var line = lines[i];
      if (/^\s*```/.test(line)) { inCode = !inCode; continue; }
      if (inCode) continue;
      var m = line.match(/^(\s*(?:#{1,6}\s+|[-*+]\s+|\d+[.)]\s+|>\s+)*)([\s\S]*)$/);
      var prefix = (m && m[1]) || '';
      var body = (m && m[2]) || '';
      if (!body.trim()) continue;

      var parts = [], re = /https?:\/\/[^\s<>()\[\]]+/g, last = 0, hit;
      while ((hit = re.exec(body))) {
        if (hit.index > last) parts.push({ t: body.slice(last, hit.index), tr: true });
        parts.push({ t: hit[0], tr: false });
        last = hit.index + hit[0].length;
      }
      if (last < body.length) parts.push({ t: body.slice(last), tr: true });

      var picked = false;
      for (var pi = 0; pi < parts.length; pi++) {
        var pt = parts[pi];
        if (!pt.tr) continue;
        if (!/[A-Za-z]{2,}/.test(pt.t)) continue;
        if (/^\s*<[^>]+>\s*$/.test(pt.t)) continue;
        pt.k = segs.length;
        segs.push(pt.t.trim());
        picked = true;
      }
      if (picked) rows.push({ i: i, prefix: prefix, parts: parts });
    }
    return {
      segs: segs,
      build: function (list) {
        var out = lines.slice();
        for (var r = 0; r < rows.length; r++) {
          var row = rows[r], str = '';
          for (var q = 0; q < row.parts.length; q++) {
            var part = row.parts[q];
            var val = part.t;
            if (part.tr && part.k !== undefined) {
              var zh = list && list[part.k];
              val = zh ? trFix(String(zh).replace(/\s*\n\s*/g, ' ').trim()) : part.t.trim();
            }
            if (!part.tr && str && !/\s$/.test(str)) str += ' ';
            str += val;
          }
          out[row.i] = row.prefix + str;
        }
        return out.join('\n');
      }
    };
  }

  /** 机器翻译常见的品牌名/术语回正 */
  function trFix(text) {
    return text
      .replace(/<ph[^>]*>/gi, '')
      .replace(/<\/ph>/gi, '')
      .replace(/base64:[A-Za-z0-9+/=]+/g, '')
      .replace(/\s{2,}/g, ' ')
      .replace(/M5\s*Launcher/gi, 'M5Launcher')
      .replace(/M5\s*Burner/gi, 'M5Burner')
      .replace(/M5\s*Stack/gi, 'M5Stack')
      .replace(/Card\s*puter/gi, 'Cardputer')
      .replace(/卡片电脑|卡片计算机/g, 'Cardputer')
      .replace(/教育课程/g, '教程')
      .replace(/瑞士刀/g, '瑞士军刀');
  }

  function trIcon() {
    return '<svg viewBox="0 0 24 24" fill="currentColor"><path d="M12.9 15.6 10.4 13l.03-.03A17.6 17.6 0 0 0 14.1 6.5H17V4.4h-6.3V2.3H8.6v2.1H2.3v2.1h9.8a15.6 15.6 0 0 1-2.7 4.9 15.4 15.4 0 0 1-1.9-2.8H5.4c.7 1.6 1.6 3.1 2.8 4.4l-4.6 4.5 1.5 1.5 4.5-4.5 2.8 2.8.5-1.7zM18.4 10h-2.1l-4.7 12.6h2.1l1.2-3.2h4.9l1.2 3.2H23L18.4 10zm-2.7 7.3 1.7-4.5 1.7 4.5h-3.4z"/></svg>';
  }

  function trBtnHtml() {
    var c = detailCtx || {};
    var label = c.busy ? '翻译中…' : (c.showing ? '查看原文' : '翻译成中文');
    return trIcon() + '<span>' + label + '</span>';
  }

  function paintDesc() {
    var c = detailCtx;
    if (!c) return;
    var box = document.getElementById('fwDesc');
    var btn = document.getElementById('trBtn');
    var note = document.getElementById('trNote');
    if (box) {
      var src = c.showing && c.zh ? c.zh : c.raw;
      box.innerHTML = md(src) || '<p>作者暂未填写固件介绍。</p>';
    }
    if (btn) {
      btn.innerHTML = trBtnHtml();
      btn.className = 'tr-btn' + (c.showing ? ' on' : '') + (c.busy ? ' busy' : '');
    }
    if (note) {
      if (c.showing) { note.textContent = '机器翻译'; note.style.display = 'inline'; }
      else if (c.autoFailed) { note.textContent = '自动翻译失败'; note.style.display = 'inline'; }
      else { note.style.display = 'none'; }
    }
  }

  function toggleTranslate() {
    var c = detailCtx;
    if (!c || c.busy) return;
    if (c.showing) {
      c.showing = false;
      try { localStorage.setItem('m5:autoZh', '0'); } catch (e) { }
      paintDesc();
      return;
    }
    if (c.zh) {
      c.showing = true;
      try { localStorage.setItem('m5:autoZh', '1'); } catch (e) { }
      paintDesc();
      return;
    }
    runTranslate(c, true);
  }

  /** 真正去翻译：loud=true 时手动触发（失败要提示），false 是进页面自动翻（静默回落到原文） */
  function runTranslate(c, loud) {
    if (!c || c.starting || c.busy) return;
    var job = trSplit(c.raw);
    if (!job.segs.length) {
      if (loud) Native.toast('这段介绍没有需要翻译的英文');
      return;
    }
    c.starting = true;
    c.busy = true;
    paintDesc();
    nativeApi('translate', [JSON.stringify(job.segs)]).then(function (d) {
      c.starting = false;
      c.busy = false;
      var list = (d && d.list) || [];
      if (!list.length) {
        c.autoFailed = true;
        paintDesc();
        if (loud) Native.toast('翻译失败，请稍后重试');
        return;
      }
      c.autoFailed = false;
      c.zh = job.build(list);
      c.showing = true;
      trCacheSet(c.id, c.raw, c.zh);
      paintDesc();
    }).catch(function (e) {
      c.starting = false;
      c.busy = false;
      c.autoFailed = true;
      paintDesc();
      if (loud) Native.toast('翻译失败：' + (e && e.message ? e.message : '网络不可用'));
    });
  }

  function renderFirmware(token, route) {
    var id = route.id;
    view.innerHTML =
      subbar('固件详情', '') +
      '<div id="fwBody">' + loadingRow('读取固件信息') + '</div>';

    var box = document.getElementById('fwBody');
    var path = '/firmwares/' + encodeURIComponent(id);

    function paint(fw) {
      if (token !== renderToken || !box) return;
      var stat = fw.statistics || {};
      var devs = (fw.supportedDevices || []).filter(function (d) { return d.deviceId === ADV.id; })
        .map(function (d) { return d.deviceName; }).filter(Boolean);
      var cats = (fw.categories || []).map(catZh).filter(Boolean);
      var chips = '';
      if (fw.sourceType === 'OFFICIAL') chips += '<span class="tag official">官方固件</span>';
      cats.forEach(function (c) { chips += '<span class="tag brand">' + esc(c) + '</span>'; });
      devs.forEach(function (d) { chips += '<span class="tag">' + esc(d) + '</span>'; });

      var cover = fw.coverUrl
        ? '<img src="' + esc(fw.coverUrl) + '" alt="" />'
        : '<div style="height:100%;display:grid;place-items:center;color:var(--text-3)">暂无封面</div>';

      var rawDesc = parseDesc(fw.firmwareDescription) || '';
      var autoZh = false;
      try { autoZh = localStorage.getItem('m5:autoZh') === '1'; } catch (e) { }
      detailCtx = { id: fw.firmwareId, raw: rawDesc, zh: trCacheGet(fw.firmwareId, rawDesc), showing: false, busy: false };
      detailCtx.showing = !!(detailCtx.zh && autoZh);
      var needAuto = autoZh && !detailCtx.zh && /[A-Za-z]{2,}/.test(rawDesc);
      var descHtml = md(detailCtx.showing ? detailCtx.zh : rawDesc) || '<p>作者暂未填写固件介绍。</p>';
      box.innerHTML =
        '<div class="detail">' +
          '<div class="detail-head">' +
            '<div class="fw-cover-box">' + cover + '</div>' +
            '<div class="fw-main">' +
              '<div class="fw-name">' + esc(fw.firmwareName) + '</div>' +
              '<div class="fw-sub">' + esc((fw.developer && fw.developer.nickname) || '社区作者') +
                ((fw.currentVersion && fw.currentVersion.versionName) ? ' · ' + esc(fw.currentVersion.versionName) : '') + '</div>' +
              (chips ? '<div class="fw-tags">' + chips + '</div>' : '') +
            '</div>' +
          '</div>' +
          '<div class="stat-line">' +
            '<span><b>' + fmt(stat.downloadCount) + '</b> 下载</span>' +
            '<span><b>' + fmt(stat.likeCount) + '</b> 点赞</span>' +
            '<span><b>' + fmt(stat.commentCount) + '</b> 评论</span>' +
          '</div>' +
          '<div class="desc-bar">' +
            '<span class="desc-bar-title">固件介绍<em class="tr-note" id="trNote" style="display:' +
              (detailCtx.showing ? 'inline' : 'none') + '">机器翻译</em></span>' +
            '<button class="tr-btn' + (detailCtx.showing ? ' on' : '') + '" id="trBtn" data-act="tr-toggle">' +
              trBtnHtml() + '</button>' +
          '</div>' +
          '<div class="detail-body clamp" id="fwDesc">' + descHtml + '</div>' +
          '<div class="desc-toggle" data-act="desc-toggle">展开全文</div>' +
          '<div class="cta detail-cta">' +
            '<button class="btn" data-act="burn" data-id="' + esc(fw.firmwareId) + '" data-name="' +
            esc(fw.firmwareName) + '" data-cover="' + esc(fw.coverUrl || '') +
            '" data-author="' + esc((fw.developer && fw.developer.nickname) || '') + '">开始烧录</button>' +
            '<button class="btn ghost" data-act="community-simulate">下载后模拟</button></div>' +
        '</div>';
      if (needAuto) runTranslate(detailCtx, false);
    }

    apiCache(path).then(function (c) { if (c && c.data) paint(c.data); });
    api(path).then(function (d) { paint(d.data); }).catch(function () {
      if (token === renderToken && box && !box.querySelector('.detail')) {
        box.innerHTML = emptyState('固件信息加载失败', '请检查网络后重试');
      }
    });
  }

  /* ---------------- 烧录 ---------------------------- */
  function nativeApi(method, args) {
    if (method === 'captchaStart') {
      return wbPost('/firmware-burn/captcha', {
        firmwareId: (args || [])[0], versionId: (args || [])[1]
      }).then(function (j) { return j && j.data !== undefined ? j.data : j; });
    }
    if (method === 'captchaVerify') {
      var clicks = (args || [])[1];
      if (typeof clicks === 'string') { try { clicks = JSON.parse(clicks); } catch (e) { clicks = []; } }
      return wbPost('/firmware-burn/captcha/verify', {
        captchaToken: (args || [])[0], clicks: clicks
      }).then(function (j) { return j && j.data !== undefined ? j.data : j; });
    }
    return new Promise(function (resolve, reject) {
      var id = 'q' + ++seq;
      pending.set(id, { resolve: function (obj) { resolve(obj && obj.data !== undefined ? obj.data : obj); }, reject: reject });
      try {
        Native[method].apply(Native, (args || []).concat([id]));
      } catch (e) {
        pending.delete(id);
        reject(e);
      }
    });
  }

  /* 模拟器参数在线下发：改参数不用发版，失败静默走本地默认 */
  (function simCfgSync() {
    var url = 'https://your-server.example.com/m5/sim-config';
    try {
      if (!window.Native || !Native.setSimConfig) return;
      fetch(url + '?t=' + Date.now()).then(function (r) { return r.json(); }).then(function (cfg) {
        if (cfg && cfg.ok !== false) { Native.setSimConfig(JSON.stringify(cfg)); }
      }).catch(function () {});
    } catch (e) {}
  })();

  function copyWithFeedback(button, text) {
    if (button.disabled) return;
    var label = button.dataset.copyLabel || button.textContent;
    button.dataset.copyLabel = label;
    clearTimeout(button.copyFeedbackTimer);
    button.setAttribute('aria-live', 'polite');
    button.disabled = true;
    nativeApi('copyText', [text]).then(function () {
      button.textContent = '已复制';
    }).catch(function () {
      button.textContent = '复制失败，点此重试';
    }).then(function () {
      button.disabled = false;
      button.copyFeedbackTimer = setTimeout(function () {
        button.textContent = label;
      }, 2500);
    });
  }

  var flashState = null;
  var flashRender = null;
  var usbTimer = null;

  function stopUsbWatch() {
    if (usbTimer) { clearInterval(usbTimer); usbTimer = null; }
    flashState = null;
    flashRender = null;
    flashReload = null;
  }

  /** 原生插拔广播：立刻重新枚举，不用手点刷新 */
  window.__usbEvent = function (kind) {
    if (!flashState || !flashRender || flashState.status === 'flashing') return;
    if (kind === 'detached') {
      flashState.devices = [];
      flashState.devIndex = -1;
      flashRender();
    }
    if (flashReload) flashReload(true);
  };

  var flashReload = null;

  window.__flashEvent = function (json) {
    var ev;
    try { ev = JSON.parse(json); } catch (e) { return; }
    if (flashState) {
      if (ev.type === 'log') {
        flashState.log.push(ev.message);
        if (flashState.status === 'flashing') flashState.message = ev.message;
      }
      if (ev.type === 'phase') flashState.phase = ev.phase;
      if (ev.type === 'progress') { flashState.progress = ev.percent; flashState.written = ev.written; }
      if (ev.type === 'done') {
        flashState.status = 'done';
        flashState.message = ev.message;
        recordFlash();
        saveFlashLog('done');
        lanReport('flash_ok', (flashState.file && (flashState.file.name || flashState.file.file)) || '');
        (function () {
          var fp = (flashState.file && flashState.file.path) || '';
          var dr = ufwDraftGet();
          lanAttest(fp).then(function () {
            var ed = window.__ufwEditPending || null;
            if (ed) {
              var aE = authGet() || {};
              lanCall('uploadFw', {
                url: UFW_BASE + '/userfw/edit', id: ed.id, path: fp,
                name: ed.form.name, cat: ed.form.cat, ver: ed.form.ver,
                desc: ed.form.desc, features: ed.form.feat,
                token: aE.token || '', did: ''
              }).then(function (r) {
                window.__ufwEditPending = null;
                Native.toast('新版本已更新');
                navigate({ name: 'userfw-fw', id: ed.id });
              }).catch(function (e) {
                window.__ufwEditPending = null;
                Native.toast('更新失败：' + ((e && e.message) || '网络异常'));
                navigate({ name: 'userfw-edit', id: ed.id });
              });
              return;
            }
            if (!dr || !fp || dr.path !== fp) {
              Native.toast('烧录完成');
              return;
            }
            ufwDraftSet({ path: fp, name: dr.name, size: dr.size, burned: true, form: dr.form });
            var d2 = ufwDraftGet();
            if (d2 && d2.autoUpload) {
              Native.toast('烧录完成，正在发布…');
              setTimeout(function () {
                ufwUploadNow(ufwDraftGet(), function () { navigate({ name: 'userfw-upload' }); });
              }, 500);
            } else {
              Native.toast('烧录完成，可以回上传页发布');
              setTimeout(function () { navigate({ name: 'userfw-upload' }); }, 1200);
            }
          }).catch(function (e) {
            Native.toast('烧录凭证上报失败：' + ((e && e.message) || '网络异常') + '，请重试');
            setTimeout(function () { navigate({ name: 'userfw-upload' }); }, 1200);
          });
        })();
      }
      if (ev.type === 'error') {
        flashState.status = 'error';
        flashState.message = ev.message;
        saveFlashLog('error');
        lanReport('flash_err', (flashState.file && (flashState.file.name || flashState.file.file)) || '');
      }
    }
    if (flashRender) flashRender();
  };

  function registerLocal(fileName, meta) {
    if (!fileName) return;
    nativeApi('localFwMeta', [fileName, JSON.stringify(meta || {})]).then(function () {
      if (current().name === 'home') refreshLib();
    }).catch(function () { });
  }


  /* ---------------- 玩家自建固件社区 ---------------- */
  var UFW_BASE = 'https://your-server.example.com/m5';
  /* 站长审核密码只留在内存：旧版写进 localStorage 明文，拿到手机或跑一段脚本就能读走后密码 */
  var cmPass = '';
  try { localStorage.removeItem('m5:apass'); } catch (e0) {}
  /* 改成 POST body：密码不再出现在 URL、访问日志、Referer 里；加 12 秒超时，弱网不再一直转圈 */
  function cmAdminFetch(v) {
    return new Promise(function (resolve, reject) {
      var x = new XMLHttpRequest();
      x.open('POST', UFW_BASE + '/admin/community', true);
      x.setRequestHeader('Content-Type', 'application/json');
      x.timeout = 12000;
      x.onload = function () {
        if (x.status === 403) { reject(new Error('密码不对')); return; }
        if (x.status < 200 || x.status >= 300) { reject(new Error('HTTP ' + x.status)); return; }
        var d = null;
        try { d = JSON.parse(x.responseText || '{}'); } catch (e1) { reject(new Error('返回格式异常')); return; }
        resolve(d);
      };
      x.onerror = function () { reject(new Error('网络异常，检查一下连接')); };
      x.ontimeout = function () { reject(new Error('网络超时，重试一下')); };
      x.send(JSON.stringify({ pass: String(v || '') }));
    });
  }
  var UFW_CATS = ['工具', '游戏', '界面与启动器', '实用工具', '开发与学习', '安全研究', '其他'];
  var AUTH_KEY = 'm5:auth';

  function authGet() {
    try { return JSON.parse(localStorage.getItem(AUTH_KEY) || 'null'); } catch (e) { return null; }
  }
  function authSet(tk, user) {
    localStorage.setItem(AUTH_KEY, JSON.stringify({ token: tk, user: user || null }));
  }
  function authClear() { localStorage.removeItem(AUTH_KEY); }
  function ufwAuthPost(path, payload) {
    return lanCall('postJson', { url: UFW_BASE + '/auth/' + path, body: JSON.stringify(payload || {}) });
  }

  function renderLogin(token, route) {
    var a = authGet();
    var from = (route && route.from) || '';
    if (a && a.token) {
      view.innerHTML = subbar('玩家社区账号') +
        '<div class="ufw-form">' +
          '<div class="ufw-lab">当前登录</div>' +
          '<div class="ufw-file-name">' + esc((a.user && a.user.nick) || '玩家') + '</div>' +
          '<div class="ufw-file-meta">账号 ' + esc((a.user && a.user.name) || '') + '</div>' +
          '<div class="ufw-file-meta">可以用用户名或注册邮箱登录</div>' +
          '<button class="btn ghost" id="lgOut">退出登录</button>' +
        '</div>';
      var lo = document.getElementById('lgOut');
      if (lo) lo.addEventListener('click', function () {
        authClear();
        Native.toast('已退出登录');
        renderLogin(token, { from: 'mine' });
      });
      return;
    }

    view.innerHTML = subbar('玩家社区账号') +
      '<div class="ufw-form">' +
        '<div class="ufw-hint">上传固件需要登录。浏览、下载、烧录都不用登录。</div>' +
        '<div class="ufw-row"><div class="ufw-lab">账号 / 邮箱</div>' +
          '<input class="ufw-input" id="lgName" maxlength="64" placeholder="用户名，或注册邮箱" autocapitalize="off" autocorrect="off" /></div>' +
        '<div class="ufw-row"><div class="ufw-lab">密码</div>' +
          '<input class="ufw-input" id="lgPass" type="password" maxlength="32" placeholder="6-32 位" /></div>' +
        '<div class="ufw-msg" id="lgMsg"></div>' +
        '<button class="btn solid" id="lgIn">登录</button>' +
        '<button class="btn ghost" id="lgReg">没有账号？用邮箱注册</button>' +
        '<button class="btn ghost" id="lgReset">忘记密码 · 用邮箱重置</button>' +
      '</div>';

    var lgMsgEl = document.getElementById('lgMsg');
    function lgMsg(txt) { if (lgMsgEl) lgMsgEl.textContent = txt; }

    function submitIn() {
      var bi = document.getElementById('lgIn');
      if (bi && bi.disabled) return;
      var name = ((document.getElementById('lgName') || {}).value || '').trim();
      var pass = (document.getElementById('lgPass') || {}).value || '';
      if (!name) { lgMsg('填账号或邮箱'); return; }
      if (pass.length < 6) { lgMsg('密码至少 6 位'); return; }
      if (bi) bi.disabled = true;
      lgMsg('正在登录…');
      ufwAuthPost('login', { name: name, pass: pass }).then(function (r) {
        if (bi) bi.disabled = false;
        if (!r || !r.token) {
          var err = (r && (r.error || r.raw)) || '';
          lgMsg(err ? ('失败：' + err) : '连不上服务器，检查网络后重试');
          return;
        }
        authSet(r.token, r.user);
        Native.toast('登录成功');
        navigate({ name: from === 'mine' ? 'mine' : 'login' });
      }).catch(function (e) {
        if (bi) bi.disabled = false;
        lgMsg((e && e.message) || '网络异常');
      });
    }

    var bi = document.getElementById('lgIn');
    if (bi) bi.addEventListener('click', submitIn);
    var br = document.getElementById('lgReg');
    if (br) br.addEventListener('click', function () { navigate({ name: 'auth-reg' }); });
    var rs = document.getElementById('lgReset');
    if (rs) rs.addEventListener('click', function () { navigate({ name: 'auth-reset' }); });
  }

  function renderReg(token) {
    view.innerHTML = subbar('注册新账号') +
      '<div class="ufw-form">' +
        '<div class="ufw-hint">注册必须验证邮箱：填邮箱 → 点发送 → 收 6 位验证码 → 填回这里。</div>' +
        '<div class="ufw-row"><div class="ufw-lab">邮箱（必填）</div>' +
          '<input class="ufw-input" id="rgEmail" maxlength="64" placeholder="验证码会发到这个邮箱" autocapitalize="off" autocorrect="off" /></div>' +
        '<button class="btn ghost" id="rgSend">发送验证码到邮箱</button>' +
        '<div class="ufw-row"><div class="ufw-lab">验证码</div>' +
          '<input class="ufw-input" id="rgCode" maxlength="6" inputmode="numeric" placeholder="邮箱里的 6 位数字" /></div>' +
        '<div class="ufw-row"><div class="ufw-lab">密码</div>' +
          '<input class="ufw-input" id="rgPass" type="password" maxlength="32" placeholder="6-32 位" /></div>' +
        '<div class="ufw-row"><div class="ufw-lab">账号名（选填）</div>' +
          '<input class="ufw-input" id="rgName" maxlength="20" placeholder="留空就用邮箱前缀" autocapitalize="off" autocorrect="off" /></div>' +
        '<div class="ufw-row"><div class="ufw-lab">昵称（选填）</div>' +
          '<input class="ufw-input" id="rgNick" maxlength="20" placeholder="留空就用账号名" /></div>' +
        '<div class="ufw-msg" id="rgMsg"></div>' +
        '<button class="btn solid" id="rgGo">注册并登录</button>' +
        '<button class="btn ghost" id="rgBack">返回登录</button>' +
      '</div>';

    var rgMsgEl = document.getElementById('rgMsg');
    function rgMsg(txt) { if (rgMsgEl) rgMsgEl.textContent = txt; }
    function rv(id) { var e = document.getElementById(id); return e ? String(e.value || '') : ''; }
    var EMR = /^[^\s@]+@[^\s@]+\.[^\s@]{2,}$/;

    var sendB = document.getElementById('rgSend');
    if (sendB) sendB.addEventListener('click', function () {
      if (sendB.disabled) return;
      var em = rv('rgEmail').trim();
      if (!em) { rgMsg('先填邮箱'); return; }
      if (!EMR.test(em)) { rgMsg('邮箱格式不对'); return; }
      sendB.disabled = true;
      rgMsg('正在发送验证码…');
      ufwAuthPost('reg-code', { email: em }).then(function (r) {
        rgMsg((r && r.msg) || '验证码已发送，去邮箱收件箱看看（含垃圾箱）');
        var left = 60;
        sendB.textContent = '已发送 ' + left + 's 后可重发';
        var iv = setInterval(function () {
          left--;
          if (left <= 0) { clearInterval(iv); sendB.disabled = false; sendB.textContent = '重新发送验证码'; }
          else sendB.textContent = '已发送 ' + left + 's 后可重发';
        }, 1000);
      }).catch(function (e) {
        sendB.disabled = false;
        rgMsg('发送失败：' + ((e && e.message) || '网络异常'));
      });
    });

    var goB = document.getElementById('rgGo');
    if (goB) goB.addEventListener('click', function () {
      if (goB.disabled) return;
      var em = rv('rgEmail').trim();
      var code = rv('rgCode').trim();
      var pass = rv('rgPass');
      if (!em) { rgMsg('注册要填邮箱'); return; }
      if (!EMR.test(em)) { rgMsg('邮箱格式不对'); return; }
      if (!code) { rgMsg('先点「发送验证码」，再把邮箱里的 6 位数字填进来'); return; }
      if (pass.length < 6 || pass.length > 32) { rgMsg('密码 6-32 位'); return; }
      goB.disabled = true;
      rgMsg('正在注册…');
      ufwAuthPost('register', {
        name: rv('rgName').trim(), pass: pass, nick: rv('rgNick').trim(), email: em, code: code
      }).then(function (r) {
        if (goB) goB.disabled = false;
        if (!r || !r.token) {
          rgMsg('失败：' + ((r && (r.error || r.raw)) || '连不上服务器'));
          return;
        }
        authSet(r.token, r.user);
        Native.toast('注册成功');
        navigate({ name: 'login', from: 'mine' });
      }).catch(function (e) {
        if (goB) goB.disabled = false;
        rgMsg((e && e.message) || '网络异常');
      });
    });

    var bk = document.getElementById('rgBack');
    if (bk) bk.addEventListener('click', function () { navigate({ name: 'login', from: 'mine' }); });
  }

  var UFW_DRAFT_KEY = 'm5:ufwDraft';

  function ufwDraftGet() {
    try {
      var d = JSON.parse(localStorage.getItem(UFW_DRAFT_KEY) || 'null');
      if (!d || !d.path) return null;
      if (Date.now() - (d.ts || 0) > 6 * 3600 * 1000) { localStorage.removeItem(UFW_DRAFT_KEY); return null; }
      return d;
    } catch (e) { return null; }
  }
  function ufwDraftSet(patch) {
    var cur = ufwDraftGet() || {};
    var out = {
      path: patch.path !== undefined ? patch.path : cur.path,
      name: patch.name !== undefined ? patch.name : cur.name,
      size: patch.size !== undefined ? patch.size : cur.size,
      burned: patch.burned !== undefined ? patch.burned : cur.burned,
      form: patch.form !== undefined ? patch.form : cur.form,
      autoUpload: patch.autoUpload !== undefined ? patch.autoUpload : cur.autoUpload,
      ts: Date.now()
    };
    if (!out.path) return;
    localStorage.setItem(UFW_DRAFT_KEY, JSON.stringify(out));
  }
  function ufwUploadNow(d, cb) {
    if (!d || !d.path) { Native.toast('没有选固件文件'); return; }
    var a = authGet() || {};
    if (!a.token) { Native.toast('请先登录'); navigate({ name: 'login', from: 'userfw-upload' }); return; }
    var f = d.form || {};
    var nm = String(f.name || '').trim() || (d.name || '新固件');
    Native.toast('正在发布…');
    lanCall('uploadFw', {
      url: UFW_BASE + '/userfw/upload',
      path: d.path,
      name: nm,
      author: (a.user && a.user.nick) || '',
      cat: f.cat || '工具',
      ver: String(f.ver || '1.0').trim(),
      desc: f.desc || '',
      features: f.feat || '',
      token: a.token,
      did: localStorage.getItem('m5:did') || '',
      coverPath: ''
    }).then(function (r) {
      if (!r || !r.id) { Native.toast('发布失败'); if (cb) cb('发布失败'); return; }
      ufwDraftClear();
      lanReport('upload', nm);
      if (r.pending) {
        Native.toast('已提交，等站长审核通过');
        navigate({ name: 'userfw' });
        return;
      }
      Native.toast('发布成功');
      navigate({ name: 'userfw-fw', id: r.id });
    }).catch(function (e) {
      var em = (e && e.message) || '网络异常';
      if (em.indexOf('请先登录') >= 0 || em.indexOf('未登录') >= 0) {
        authClear();
        Native.toast('登录已过期，请重新登录');
        navigate({ name: 'login', from: 'userfw-upload' });
        return;
      }
      if (em.indexOf('还没在这台设备上烧录过') >= 0) {
        ufwDraftSet({ burned: false, autoUpload: true });
        var dd = ufwDraftGet();
        Native.toast('校验没过，重新烧录一次');
        if (dd) {
          navigate({
            name: 'flash', mode: 'file', firmwareName: dd.name,
            file: { path: dd.path, name: dd.name, size: dd.size }, autoStart: true
          });
        }
        return;
      }
      Native.toast('发布失败：' + em);
      if (cb) cb(em);
    });
  }

  function ufwDraftClear() { localStorage.removeItem(UFW_DRAFT_KEY); }
  function ufwFormRead() {
    function g(id) { var e = document.getElementById(id); return e ? e.value : ''; }
    return { name: g('ufwName'), cat: g('ufwCat'), ver: g('ufwVer'), desc: g('ufwDesc'), feat: g('ufwFeat') };
  }

  var ufwCover = null;
  var ufwFile = null;
  var ufwPickTarget = '';

  function ufwSetFw(path, name, size) {
    if (Number(size || 0) < 1024) { Native.toast('文件太小，不像有效固件'); return; }
    if (Number(size || 0) > 33554432) { Native.toast('固件不能超过 32MB'); return; }
    ufwFile = { path: path, name: name || path, size: size || 0 };
    ufwDraftSet({ path: path, name: name || path, size: size || 0, burned: false, form: ufwFormRead() });
    var t = document.getElementById('ufwFwTxt');
    if (t) t.textContent = '已选：' + (name || path) + ' · ' + fmtSize(size);
    var nm = document.getElementById('ufwName');
    if (nm && !nm.value) nm.value = String(name || '').replace(/\.bin$/i, '');
  }

  function ufwCoverSet(path, name, size) {
    if (Number(size || 0) > 3145728) { Native.toast('封面不能超过 3MB'); return; }
    var low = String(name || path || '').toLowerCase();
    if (!/\.(png|jpg|jpeg)$/.test(low) && !/\.(png|jpg|jpeg)$/.test(String(path || '').toLowerCase())) {
      Native.toast('提示：封面只认 PNG / JPEG，选错格式不会上传封面');
    }
    ufwCover = { path: path, name: name || path, size: size || 0 };
    var t = document.getElementById('ufwCoverTxt');
    if (t) t.textContent = '已选：' + (name || path) + ' · ' + fmtSize(size);
    var b = document.getElementById('ufwPickCover');
    if (b) b.textContent = '换一张';
  }

  function withTimeout(p, ms, msg) {
    return new Promise(function (resolve, reject) {
      var done = false;
      var t = setTimeout(function () {
        if (!done) { done = true; reject(new Error(msg || '网络超时')); }
      }, ms || 15000);
      p.then(function (v) { if (!done) { done = true; clearTimeout(t); resolve(v); } },
        function (e) { if (!done) { done = true; clearTimeout(t); reject(e); } });
    });
  }

  function ufwGet(path, ms) {
    return withTimeout(callNative('get', UFW_BASE + '/userfw' + path).then(function (r) {
      return (r && r.data !== undefined) ? r.data : r;
    }), ms || 15000, '服务器没响应，连上网络后点重试');
  }

  function ufwPost(path, obj) {
    return withTimeout(lanCall('postJson', {
      url: UFW_BASE + '/userfw' + path, body: JSON.stringify(obj || {})
    }), 15000, '服务器没响应，连上网络后点重试');
  }

  function ufwCard(it) {
    var cover = it.cover
      ? '<img loading="lazy" src="' + esc(it.cover) + '" alt="" />'
      : '<div class="grid-cover-empty">固件</div>';
    var ver = String(it.ver || '1.0').replace(/^v+/i, '');
    var st = it.status === 'pending' ? '<span class="grid-ver" style="background:#b26a00">待审</span>'
      : (it.status === 'rejected' ? '<span class="grid-ver" style="background:#c62828">已驳回</span>' : '<span class="grid-ver">v' + esc(ver) + '</span>');
    return '<div class="grid-card" data-act="ufw-open" data-id="' + esc(it.id) + '">' +
      '<div class="grid-cover">' + cover + st + '</div>' +
      '<div class="grid-body">' +
        '<div class="grid-name">' + esc(it.name) + '</div>' +
        '<div class="grid-cat">' + esc(it.cat || '其他') + '</div>' +
        '<div class="grid-foot"><span class="grid-author">' + esc(it.author) + '</span>' +
          '<span class="grid-stats">' + icons.download + fmt(it.downloads || 0) + '</span></div>' +
      '</div></div>';
  }

  function renderUserFw(token) {
    try {
      callNative('get', UFW_BASE + '/site-cfg').then(function (r) {
        var b = r && r.data && r.data.banner;
        var el = document.getElementById('ufwBanner');
        if (b && el) { el.style.display = ''; el.textContent = b; }
      }).catch(function () { });
    } catch (e) { }
    view.innerHTML = topbar('玩家固件', '') +
      '<div class="ufw-hint">玩家自己做的 Cardputer ADV 固件，可以直接下载或烧录。</div>' +
      '<div class="ufw-hint" id="ufwBanner" style="display:none"></div>' +
      '<div class="fw-grid" id="ufwList">' + loadingRow('读取玩家固件') + '</div>';
    var box = document.getElementById('ufwList');
    try {
      var cached0 = JSON.parse(localStorage.getItem('m5:ufwCache') || 'null');
      if (cached0 && cached0.length) box.innerHTML = cached0.map(ufwCard).join('');
    } catch (e) { }
    ufwGet('/list?pageSize=50').then(function (d) {
      if (token !== renderToken || !box) return;
      var rows = (d && d.rows) || [];
      try { localStorage.setItem('m5:ufwCache', JSON.stringify(rows)); } catch (e) { }
      box.innerHTML = rows.length ? rows.map(ufwCard).join('') :
        emptyState('还没有玩家固件', '进「我的 → 我的固件」发布你的第一个');
    }).catch(function (e) {
      if (token !== renderToken || !box) return;
      box.innerHTML = emptyState('没连上服务器', (e && e.message) || '网络异常') +
        '<button class="btn ghost" id="ufwRetry" style="margin:0 16px 24px">重新加载</button>';
      var rb = document.getElementById('ufwRetry');
      if (rb) rb.addEventListener('click', function () { renderUserFw(token); });
    });
  }

  function ufwDownload(it, burn) {
    if (!window.LanBridge) { Native.toast('当前版本不支持，请升级 App'); return; }
    Native.toast('正在下载 ' + it.name + '…');
    lanCall('downloadUrl', { url: it.file, name: String(it.name).replace(/[^\w\u4e00-\u9fa5.-]+/g, '_') + '.bin' })
      .then(function (r) {
        if (!r || !r.path) { Native.toast('下载失败'); return; }
        registerLocal(r.name, { name: it.name, version: it.ver || '', source: 'userfw' });
        lanReport('download', it.name + ' ' + (it.ver || ''));
        if (burn) {
          navigate({
            name: 'flash', mode: 'file', firmwareName: r.name,
            file: { path: r.path, name: r.name, size: r.size }, autoStart: true
          });
        } else {
          Native.toast('已保存到本机固件：' + r.name);
        }
      }).catch(function (e) { Native.toast('下载失败：' + (e.message || '网络异常')); });
  }

  function renderUserFwFw(token, route) {
    var id = route.id;
    view.innerHTML = subbar('固件详情', '<button class="sub-act" id="ufwTopReport">举报</button>') +
      '<div id="ufwDetail">' + loadingRow() + '</div>';
    var box = document.getElementById('ufwDetail');
    var aDetail = authGet() || {};
    ufwPost('/fw', { id: id, token: aDetail.token || '' }).then(function (d) {
      if (token !== renderToken || !box) return;
      var it = (d && d.data) || {};
      var cover = it.cover
        ? '<img src="' + esc(it.cover) + '" alt="" />'
        : '<div class="ufw-hero-ph">' + esc(initials(it.name)) + '</div>';
      var feats = (it.features || []).map(function (t) { return '<li>' + esc(t) + '</li>'; }).join('');
      box.innerHTML =
        '<div class="ufw-hero">' + cover + '</div>' +
        '<div class="ufw-head">' +
          '<div class="ufw-name">' + esc(it.name) + '</div>' +
          '<div class="ufw-meta">' + esc(it.author) + ' · v' + esc(String(it.ver || '1.0').replace(/^v+/i, '')) +
            ' · ' + fmtSize(it.size) + '</div>' +
          '<div class="ufw-tags"><span class="tag">' + esc(it.cat || '其他') + '</span>' +
            '<span class="tag">Cardputer ADV</span>' +
            '<span class="ufw-dl">' + (it.downloads || 0) + ' 下载</span></div>' +
        '</div>' +
        '<div class="ufw-sec"><div class="ufw-sec-t">固件介绍</div>' +
          '<div class="ufw-desc">' + (it.desc ? esc(it.desc).replace(/\n/g, '<br/>') : '作者没写介绍') + '</div></div>' +
        (feats ? '<div class="ufw-sec"><div class="ufw-sec-t">功能特性</div><ul class="ufw-feats">' + feats + '</ul></div>' : '') +
        (it.sha256 ? '<div class="ufw-sec"><div class="ufw-sec-t">校验</div><div class="ufw-sha" data-act="copy-sha" data-sha="' + esc(it.sha256) + '">' + esc(it.sha256.slice(0, 16)) + '… <span style="color:#2f6fed">复制完整</span></div>' +
          (it.updatedTs ? '<div class="ufw-file-meta" style="margin-top:6px">更新于 ' + cmtTime(it.updatedTs) + '（本机有旧版就重新烧一次）</div>' : '') + '</div>' : '') +
        '<div class="ufw-actions">' +
          '<button class="btn solid" id="ufwBurn">开始烧录</button>' +
          '<button class="btn ghost" id="ufwDl">下载 .bin</button>' +
        '</div>' +
        (it.mine
          ? '<div class="ufw-sub-actions">' +
              '<button class="btn ghost" id="ufwSetCover">设置封面图</button>' +
              '<button class="btn ghost" id="ufwManage">管理固件</button>' +
            '</div>'
          : '') +
        '<div class="ufw-sec"><div class="ufw-sec-t">玩家评论</div>' +
          '<div id="ufwCmtList"><div class="ufw-empty">正在加载…</div></div>' +
          '<div class="ufw-cmt-row">' +
            '<input class="ufw-input" id="ufwCmtIn" maxlength="300" placeholder="说点什么，需要登录" />' +
            '<button class="btn solid" id="ufwCmtSend">发表</button>' +
          '</div>' +
        '</div>';
      var b1 = document.getElementById('ufwBurn');
      var b2 = document.getElementById('ufwDl');
      if (b1) b1.addEventListener('click', function () { ufwDownload(it, true); });
      if (b2) b2.addEventListener('click', function () { ufwDownload(it, false); });
      var sc = document.getElementById('ufwSetCover');
      if (sc) sc.addEventListener('click', function () {
        var a = authGet() || {};
        if (!a.token) { Native.toast('先登录再换封面'); return; }
        lanCall('openWeb', {
          url: UFW_BASE + '/userfw/cover-edit?id=' + encodeURIComponent(it.id) +
               '&token=' + encodeURIComponent(a.token) + '&pick=1'
        }).catch(function (e) {
          Native.toast('打不开封面编辑器：' + ((e && e.message) || '当前版本不支持'));
        });
      });

      function cmtTime(ts) {
        var d = new Date(ts || 0);
        var p = function (n) { return n < 10 ? '0' + n : '' + n; };
        return p(d.getMonth() + 1) + '-' + p(d.getDate()) + ' ' + p(d.getHours()) + ':' + p(d.getMinutes());
      }
      function paintCmts(d) {
        var box2 = document.getElementById('ufwCmtList');
        if (!box2) return;
        var list = (d && d.list) || [];
        if (!list.length) { box2.innerHTML = '<div class="ufw-empty">还没有评论，来做第一个</div>'; return; }
        box2.innerHTML = list.slice().reverse().map(function (c) {
          return '<div class="ufw-cmt-item"><div class="ufw-cmt-h">' + esc(c.name || '玩家') +
            ' · ' + cmtTime(c.ts) + '</div><div class="ufw-cmt-t">' + esc(c.text || '') + '</div></div>';
        }).join('');
      }
      ufwGet('/comment?id=' + encodeURIComponent(it.id)).then(paintCmts).catch(function () {
        var box2 = document.getElementById('ufwCmtList');
        if (box2) box2.innerHTML = '<div class="ufw-empty">评论加载失败</div>';
      });

      var csi = document.getElementById('ufwCmtSend');
      if (csi) csi.addEventListener('click', function () {
        var a = authGet() || {};
        if (!a.token) { Native.toast('先登录再评论'); navigate({ name: 'login', from: 'userfw-fw' }); return; }
        var inp = document.getElementById('ufwCmtIn');
        var txt = ((inp && inp.value) || '').trim();
        if (!txt) { Native.toast('写点什么再发'); return; }
        csi.disabled = true;
        lanCall('postJson', {
          url: UFW_BASE + '/userfw/comment',
          body: JSON.stringify({ id: it.id, text: txt, token: a.token })
        }).then(function (r) {
          csi.disabled = false;
          if (inp) inp.value = '';
          paintCmts(r);
          Native.toast('已发表');
        }).catch(function (e) {
          csi.disabled = false;
          Native.toast('发不出去：' + ((e && e.message) || '网络异常'));
        });
      });

      var mg = document.getElementById('ufwManage');
      if (mg) mg.addEventListener('click', function () { navigate({ name: 'userfw-edit', id: it.id }); });
      var tr = document.getElementById('ufwTopReport');
      if (tr) tr.addEventListener('click', function () { navigate({ name: 'userfw-report', id: it.id }); });
    }).catch(function (e) {
      if (token === renderToken && box) box.innerHTML = emptyState('固件不存在', e.message || '可能已被作者删除');
    });
  }

  function cmAdminLogin(token) {
    view.innerHTML = subbar('内容审核') +
      '<div class="ufw-form">' +
        '<div class="ufw-desc">站长入口：输入后台管理员密码，就能在手机上查看玩家评论和举报。</div>' +
        '<div class="ufw-row"><div class="ufw-lab">管理员密码</div>' +
          '<input class="ufw-input" id="apIn" type="password" maxlength="32" placeholder="后台管理员密码" /></div>' +
        '<button class="btn solid" id="apGo">进入审核</button>' +
      '</div>';
    var go = document.getElementById('apGo');
    if (go) go.addEventListener('click', function () {
      var v = (document.getElementById('apIn').value || '').trim();
      if (!v) { Native.toast('先输密码'); return; }
      go.disabled = true;
      cmAdminFetch(v).then(function () {
        cmPass = v;
        renderCmAdmin(token);
      }).catch(function (e) {
        go.disabled = false;
        Native.toast((e && e.message) || '密码不对');
      });
    });
  }

  function renderUserFwInbox(token) {
    var a0 = authGet() || {};
    if (!a0.token) {
      view.innerHTML = subbar('我收到的反馈') +
        '<div class="ufw-form"><div class="ufw-desc">先登录，而且得是发布过固件的账号。</div></div>';
      return;
    }
    view.innerHTML = subbar('我收到的反馈') + '<div id="ibBox">' + loadingRow('读取评论与举报') + '</div>';
    var box = document.getElementById('ibBox');
    function timeOf(ts) {
      var d = new Date(ts || 0);
      var p = function (n) { return n < 10 ? '0' + n : '' + n; };
      return '' + d.getFullYear() + '-' + p(d.getMonth() + 1) + '-' + p(d.getDate()) + ' ' + p(d.getHours()) + ':' + p(d.getMinutes());
    }
    function paint() {
      ufwPost('/inbox', { token: a0.token }).then(function (d) {
        if (token !== renderToken || !box) return;
        var cms = (d && d.comments) || [];
        var rps = (d && d.reports) || [];
        var rpOpen = rps.filter(function (x) { return !x.done; }).length;
        var cmHtml = cms.length ? cms.map(function (c) {
          return '<div class="ufw-cmt-item"' + (c.unread ? ' style="border-left:3px solid #e5484d;padding-left:9px"' : '') +
            '><div class="ufw-cmt-h">' +
            (c.unread ? '<span class="badge-count hot" style="margin-right:6px">新</span>' : '') +
            esc(c.name) + ' · ' + timeOf(c.ts) + '</div>' +
            '<div class="ufw-cmt-t">' + esc(c.text) + '</div>' +
            '<div class="ufw-cmt-h" style="margin-top:6px">来自「' + esc(c.fw) + '」</div>' +
            '<button class="btn ghost" style="height:34px;font-size:12px;margin-top:6px" data-ccid="' + esc(c.cid) +
              '" data-cid="' + esc(c.id) + '">删除这条评论</button></div>';
        }).join('') : '<div class="ufw-empty">还没有人对你的固件评论</div>';
        var rpHtml = rps.length ? rps.map(function (r) {
          return '<div class="ufw-cmt-item"><div class="ufw-cmt-h">举报 · ' + timeOf(r.ts) +
            (r.done ? ' · <span style="color:#1f7a3d">已处理</span>' : ' · <span style="color:#c0392b">待处理</span>') + '</div>' +
            '<div class="ufw-cmt-t">' + esc(r.reason || '（没写原因）') + '</div>' +
            '<div class="ufw-cmt-h" style="margin-top:6px">「' + esc(r.fw) + '」 · 由站方处理</div></div>';
        }).join('') : '<div class="ufw-empty">还没有人举报你的固件</div>';
        box.innerHTML =
          '<div class="ufw-sec"><div class="ufw-sec-t">玩家评论 ' + cms.length + '</div>' + cmHtml + '</div>' +
          '<div class="ufw-sec"><div class="ufw-sec-t">举报 ' + rps.length +
            (rpOpen ? ' · <span style="color:#c0392b">' + rpOpen + ' 待处理</span>' : '') + '</div>' + rpHtml + '</div>';
        ufwPost('/read', { token: a0.token }).catch(function () { });
        box.querySelectorAll('[data-ccid]').forEach(function (b) {
          b.addEventListener('click', function () {
            lanCall('postJson', {
              url: UFW_BASE + '/userfw/comment-del',
              body: JSON.stringify({ id: b.getAttribute('data-cid'), cid: b.getAttribute('data-ccid'), token: a0.token })
            }).then(function () { Native.toast('已删除'); paint(); })
              .catch(function (e) { Native.toast('删不掉：' + ((e && e.message) || '网络异常')); });
          });
        });
      }).catch(function (e) {
        if (token !== renderToken || !box) return;
        if (e && e.message === '密码不对') { cmPass = ''; cmAdminLogin(token); return; }
        box.innerHTML = emptyState('加载失败', (e && e.message) || '登录可能过期，重新登录试试');
      });
    }
    paint();
  }

  function renderCmAdmin(token) {
    var pass = cmPass;
    if (!pass) { cmAdminLogin(token); return; }
    view.innerHTML = subbar('内容审核', '<button class="sub-act" id="apOut">退出</button>') +
      '<div id="cmBox">' + loadingRow('读取评论与举报') + '</div>';
    var box = document.getElementById('cmBox');
    var out = document.getElementById('apOut');
    if (out) out.addEventListener('click', function () {
      cmPass = '';
      cmAdminLogin(token);
    });

    function timeOf(ts) {
      var d = new Date(ts || 0);
      var p = function (n) { return n < 10 ? '0' + n : '' + n; };
      return '' + d.getFullYear() + '-' + p(d.getMonth() + 1) + '-' + p(d.getDate()) + ' ' + p(d.getHours()) + ':' + p(d.getMinutes());
    }

    function paint() {
      cmAdminFetch(pass).then(function (d) {
        if (token !== renderToken || !box) return;
        var cms = (d && d.comments) || [];
        var rps = (d && d.reports) || [];
        var rpOpen = rps.filter(function (x) { return !x.done; }).length;

        var cmHtml = cms.length ? cms.map(function (c) {
          return '<div class="ufw-cmt-item"><div class="ufw-cmt-h">' + esc(c.name) + ' · ' + timeOf(c.ts) + '</div>' +
            '<div class="ufw-cmt-t">' + esc(c.text) + '</div>' +
            '<div class="ufw-cmt-h" style="margin-top:6px">在「' + esc(c.fw) + '」下面</div>' +
            '<button class="btn ghost" style="height:34px;font-size:12px;margin-top:6px" data-cmdel="' +
              esc(c.id) + '" data-ccid="' + esc(c.cid) + '">删除这条评论</button></div>';
        }).join('') : '<div class="ufw-empty">还没有玩家评论</div>';

        var rpHtml = rps.length ? rps.map(function (r) {
          return '<div class="ufw-cmt-item"><div class="ufw-cmt-h">' + esc(r.by) + ' · ' + timeOf(r.ts) +
            (r.done ? ' · <span style="color:#1f7a3d">已处理</span>' : ' · <span style="color:#c0392b">待处理</span>') + '</div>' +
            '<div class="ufw-cmt-t">' + esc(r.reason || '（没写原因）') + '</div>' +
            '<div class="ufw-cmt-h" style="margin-top:6px">「' + esc(r.fw) + '」' + (r.did ? ' · 设备 …' + esc(String(r.did).slice(-6)) : '') + '</div>' +
            '<div style="display:flex;gap:8px;margin-top:8px">' +
              '<button class="btn ghost" style="height:34px;font-size:12px;flex:1" data-rp="' +
                esc(r.id) + '" data-rpi="' + r.i + '" data-rpdone="' + (r.done ? '0' : '1') + '">' +
                (r.done ? '退回待处理' : '标记已处理') + '</button>' +
              '<button class="btn ghost" style="height:34px;font-size:12px;flex:1" data-rpdel="' +
                esc(r.id) + '" data-rpdi="' + r.i + '">删除</button>' +
            '</div></div>';
        }).join('') : '<div class="ufw-empty">还没有举报</div>';

        box.innerHTML =
          '<div class="ufw-sec"><div class="ufw-sec-t">玩家评论 ' + cms.length + '</div>' + cmHtml + '</div>' +
          '<div class="ufw-sec"><div class="ufw-sec-t">玩家举报 ' + rps.length +
            (rpOpen ? ' · <span style="color:#c0392b">' + rpOpen + ' 待处理</span>' : '') + '</div>' + rpHtml + '</div>';

        box.querySelectorAll('[data-cmdel]').forEach(function (b) {
          b.addEventListener('click', function () {
            lanCall('postJson', {
              url: UFW_BASE + '/admin/comment-del',
              body: JSON.stringify({ pass: pass, id: b.getAttribute('data-cmdel'), cid: b.getAttribute('data-ccid') })
            }).then(function () { Native.toast('已删除'); paint(); })
              .catch(function (e) { Native.toast('删不掉：' + ((e && e.message) || '网络异常')); });
          });
        });
        box.querySelectorAll('[data-rp]').forEach(function (b) {
          b.addEventListener('click', function () {
            var done = b.getAttribute('data-rpdone') === '1';
            lanCall('postJson', {
              url: UFW_BASE + '/admin/report-set',
              body: JSON.stringify({ pass: pass, id: b.getAttribute('data-rp'), i: Number(b.getAttribute('data-rpi')), done: done })
            }).then(function () { Native.toast(done ? '已标记处理' : '已退回'); paint(); })
              .catch(function (e) { Native.toast('操作失败：' + ((e && e.message) || '网络异常')); });
          });
        });
        box.querySelectorAll('[data-rpdel]').forEach(function (b) {
          b.addEventListener('click', function () {
            lanCall('postJson', {
              url: UFW_BASE + '/admin/report-del',
              body: JSON.stringify({ pass: pass, id: b.getAttribute('data-rpdel'), i: Number(b.getAttribute('data-rpdi')) })
            }).then(function () { Native.toast('已删除'); paint(); })
              .catch(function (e) { Native.toast('删不掉：' + ((e && e.message) || '网络异常')); });
          });
        });
      }).catch(function (e) {
        if (token !== renderToken || !box) return;
        var m = (e && e.message) || '网络异常';
        if (m.indexOf('密码') >= 0) { cmAdminLogin(token); return; }
        box.innerHTML = emptyState('加载失败', m);
      });
    }
    paint();
  }

  function renderUserFwMine(token) {
    var a0 = authGet() || {};
    if (!a0.token) {
      view.innerHTML = subbar('我的固件') +
        '<div class="ufw-form"><div class="ufw-desc">要先登录，才能看到你发布的固件。</div>' +
        '<button class="btn solid" id="mLogin">去登录</button></div>';
      var lg = document.getElementById('mLogin');
      if (lg) lg.addEventListener('click', function () { navigate({ name: 'login', from: 'mine' }); });
      return;
    }
    view.innerHTML = topbar('我的固件', '', '<span class="ufw-top-btn" id="mUp" role="button">上传</span>') +
      '<div class="ufw-hint">这里只有你自己发布的固件，点进去可以改资料、换封面、换新版本或删除。</div>' +
      '<div class="ufw-hint" id="mStat" style="margin-top:-8px">正在读取评论和举报…</div>' +
      '<div class="fw-grid" id="mList">' + loadingRow('读取我的固件') + '</div>';
    var box = document.getElementById('mList');
    var up = document.getElementById('mUp');
    if (up) up.addEventListener('click', function () { navigate({ name: 'userfw-upload' }); });
    ufwPost('/inbox', { token: a0.token }).then(function (d) {
      var st = document.getElementById('mStat');
      if (!st) return;
      var c0 = ((d && d.comments) || []).length;
      var r0 = ((d && d.reports) || []);
      if (!c0 && !r0.length) { st.textContent = '还没有人评论或举报你的固件'; return; }
      st.innerHTML = '收到评论 ' + c0 + ' 条 · 举报 ' + r0.length + ' 条' +
        (r0.filter(function (x) { return !x.done; }).length ? '（' + r0.filter(function (x) { return !x.done; }).length + ' 待处理）' : '') +
        ' · <a data-act="nav" data-route="userfw-inbox" style="border-bottom:1px solid currentColor">查看</a>';
    }).catch(function () {
      var st0 = document.getElementById('mStat');
      if (st0) st0.textContent = '';
    });

    ufwPost('/list', { mine: 1, pageSize: 50, token: a0.token }).then(function (d) {
      if (token !== renderToken || !box) return;
      var rows = (d && (d.rows || d.list)) || [];
      box.innerHTML = rows.length ? rows.map(function (it) {
        return '<div class="ufw-cell">' + ufwCard(it) +
          '<div class="ufw-cell-act">' +
            '<button type="button" class="ufw-mini" data-mg="' + it.id + '">管理</button>' +
            '<button type="button" class="ufw-mini danger" data-del="' + it.id + '">删除</button>' +
          '</div></div>';
      }).join('') : emptyState('还没发布过固件', '点右上角「上传」发第一个');
      box.querySelectorAll('[data-mg]').forEach(function (b) {
        b.addEventListener('click', function (e) {
          e.stopPropagation();
          navigate({ name: 'userfw-edit', id: b.getAttribute('data-mg') });
        });
      });
      var armed = {};
      box.querySelectorAll('[data-del]').forEach(function (b) {
        b.addEventListener('click', function (e) {
          e.stopPropagation();
          var id = b.getAttribute('data-del');
          if (!armed[id]) {
            armed[id] = 1;
            b.textContent = '再点确认';
            setTimeout(function () { armed[id] = 0; if (b) b.textContent = '删除'; }, 4000);
            return;
          }
          b.disabled = true;
          b.textContent = '删除中…';
          lanCall('postJson', {
            url: UFW_BASE + '/userfw/delete',
            body: JSON.stringify({ id: id, token: a0.token })
          }).then(function () {
            Native.toast('已删除');
            renderUserFwMine(token);
          }).catch(function (er) {
            b.disabled = false;
            b.textContent = '删除';
            Native.toast('删除失败：' + ((er && er.message) || '网络异常'));
          });
        });
      });
    }).catch(function (e) {
      if (token === renderToken && box) {
        box.innerHTML = emptyState('加载失败', (e && e.message) || '登录可能过期，重新登录试试');
      }
    });
  }

  function renderUserFwReport(token, route) {
    var id = route.id;
    var a0 = authGet() || {};
    view.innerHTML = subbar('举报固件') +
      '<div class="ufw-form">' +
        '<div class="ufw-lab">举报原因</div>' +
        '<textarea class="ufw-input" id="rpWhy" rows="4" maxlength="200" placeholder="说清楚问题：冒充别人作品、违规内容、根本烧不进去…"></textarea>' +
        '<button class="btn solid" id="rpSend">提交举报</button>' +
        '<div class="ufw-msg" id="rpMsg"></div>' +
        '<button class="btn ghost" id="rpMine">我的举报记录</button>' +
      '</div>';
    var rm = document.getElementById('rpMine');
    if (rm) rm.addEventListener('click', function () { navigate({ name: 'userfw-myrep' }); });
    var send = document.getElementById('rpSend');
    var msg = document.getElementById('rpMsg');
    if (send) send.addEventListener('click', function () {
      var why = (document.getElementById('rpWhy').value || '').trim();
      if (!why) { msg.textContent = '写一句原因，方便管理员处理'; return; }
      send.disabled = true;
      lanCall('postJson', {
        url: UFW_BASE + '/userfw/report',
        body: JSON.stringify({ id: id, reason: why, token: a0.token || '' })
      }).then(function (r) {
        send.disabled = false;
        msg.textContent = (r && r.msg) || '已收到举报';
        Native.toast((r && (r.rid ? '已收到，编号 ' + r.rid : r.msg)) || '已收到举报');
      }).catch(function (e) {
        send.disabled = false;
        msg.textContent = '提交失败：' + ((e && e.message) || '网络异常');
      });
    });
  }

  var ufwEditFile = null;

  function renderAuthReset(token) {
    view.innerHTML = subbar('用邮箱重置密码') +
      '<div class="ufw-form">' +
        '<div class="ufw-hint">只有注册时填过邮箱的账号能重置，验证码 10 分钟内有效。</div>' +
        '<div class="ufw-row"><div class="ufw-lab">邮箱</div>' +
          '<input class="ufw-input" id="rsEmail" maxlength="64" placeholder="注册时填的那个邮箱" autocapitalize="off" autocorrect="off" /></div>' +
        '<button class="btn ghost" id="rsSend">发送验证码</button>' +
        '<div class="ufw-row"><div class="ufw-lab">验证码</div>' +
          '<input class="ufw-input" id="rsCode" maxlength="6" inputmode="numeric" placeholder="6 位数字" /></div>' +
        '<div class="ufw-row"><div class="ufw-lab">新密码</div>' +
          '<input class="ufw-input" id="rsPass" type="password" maxlength="32" placeholder="6-32 位" /></div>' +
        '<div class="ufw-msg" id="rsMsg"></div>' +
        '<button class="btn solid" id="rsGo">重置密码</button>' +
      '</div>';
    var msg = document.getElementById('rsMsg');
    var sendB = document.getElementById('rsSend');
    var goB = document.getElementById('rsGo');
    function emNow() { return ((document.getElementById('rsEmail') || {}).value || '').trim(); }
    if (sendB) sendB.addEventListener('click', function () {
      var e0 = emNow();
      if (!e0) { msg.textContent = '先填邮箱'; return; }
      sendB.disabled = true;
      msg.textContent = '正在发送…';
      ufwAuthPost('reset-request', { email: e0 }).then(function (r) {
        sendB.disabled = false;
        msg.textContent = (r && r.msg) || '如果这个邮箱注册过，就会收到验证码';
      }).catch(function (er) {
        sendB.disabled = false;
        msg.textContent = '发送失败：' + ((er && er.message) || '网络异常');
      });
    });
    if (goB) goB.addEventListener('click', function () {
      var e1 = emNow();
      var c1 = ((document.getElementById('rsCode') || {}).value || '').trim();
      var p1 = (document.getElementById('rsPass') || {}).value || '';
      if (!e1) { msg.textContent = '先填邮箱'; return; }
      if (!c1) { msg.textContent = '填验证码'; return; }
      if (p1.length < 6) { msg.textContent = '新密码至少 6 位'; return; }
      goB.disabled = true;
      msg.textContent = '正在重置…';
      ufwAuthPost('reset-verify', { email: e1, code: c1, pass: p1 }).then(function (r) {
        goB.disabled = false;
        msg.textContent = (r && r.msg) || '密码已重置';
        Native.toast('密码已重置，用新密码登录');
        setTimeout(function () { navigate({ name: 'login', from: 'mine' }); }, 900);
      }).catch(function (er) {
        goB.disabled = false;
        msg.textContent = '重置失败：' + ((er && er.message) || '网络异常');
      });
    });
  }

  function renderUserFwMyRep(token) {
    var a0 = authGet() || {};
    view.innerHTML = subbar('我的举报') + '<div id="mrBox">' + loadingRow('读取举报记录') + '</div>';
    var box = document.getElementById('mrBox');
    function t3(ts) {
      var d = new Date(ts || 0);
      var p = function (n) { return n < 10 ? '0' + n : '' + n; };
      return '' + d.getFullYear() + '-' + p(d.getMonth() + 1) + '-' + p(d.getDate()) + ' ' + p(d.getHours()) + ':' + p(d.getMinutes());
    }
    ufwPost('/my-reports', { token: a0.token || '' }).then(function (d) {
      if (token !== renderToken || !box) return;
      var rows = (d && d.rows) || [];
      if (!rows.length) {
        box.innerHTML = '<div class="ufw-empty">还没有举报记录。在固件详情页右上角点「举报」可以提交，提交后会有一条这样的回执。</div>';
        return;
      }
      box.innerHTML = rows.map(function (r) {
        return '<div class="ufw-cmt-item"><div class="ufw-cmt-h">' +
          (r.done ? '<span style="color:#1f7a3d">已处理</span>' : '<span style="color:#c0392b">待处理</span>') +
          ' · ' + t3(r.ts) + (r.rid ? ' · 编号 ' + esc(r.rid) : '') + '</div>' +
          '<div class="ufw-cmt-t">' + esc(r.reason || '（没写原因）') + '</div>' +
          '<div class="ufw-cmt-h" style="margin-top:6px">「' + esc(r.fw) + '」</div></div>';
      }).join('');
    }).catch(function (e) {
      if (token === renderToken && box) box.innerHTML = emptyState('加载失败', (e && e.message) || '网络异常');
    });
  }

  function renderUserFwEdit(token, route) {
    var id = route.id;
    ufwEditFile = null;
    var a0 = authGet() || {};
    if (!a0.token) {
      view.innerHTML = subbar('管理固件') +
        '<div class="ufw-form"><div class="ufw-desc">要先登录，而且得是你自己发布的那个固件。</div>' +
        '<button class="btn solid" id="edLogin">去登录</button></div>';
      var lg = document.getElementById('edLogin');
      if (lg) lg.addEventListener('click', function () { navigate({ name: 'login', from: 'mine' }); });
      return;
    }
    view.innerHTML = subbar('管理固件') + '<div id="ufwEditBox">' + loadingRow() + '</div>';
    var box = document.getElementById('ufwEditBox');
    ufwPost('/fw', { id: id, token: a0.token }).then(function (d) {
      if (token !== renderToken || !box) return;
      var it = (d && d.data) || {};
      if (!it.mine) {
        box.innerHTML = '<div class="ufw-form"><div class="ufw-desc">这个固件不是你发布的，不能改。' +
          '（只认发布它的那个登录账号）</div></div>';
        return;
      }
      var feats = (it.features || []).join('\n');
      box.innerHTML = '<div class="ufw-form">' +
        '<div class="ufw-row"><div class="ufw-lab">名称</div><input class="ufw-input" id="edName" maxlength="40" value="' + esc(it.name) + '" /></div>' +
        '<div class="ufw-row"><div class="ufw-lab">分类</div><select class="ufw-input" id="edCat">' +
          UFW_CATS.map(function (c) {
            return '<option' + ((it.cat || '工具') === c ? ' selected' : '') + '>' + esc(c) + '</option>';
          }).join('') + '</select></div>' +
        '<div class="ufw-row"><div class="ufw-lab">版本</div><input class="ufw-input" id="edVer" maxlength="20" value="' + esc(it.ver || '1.0') + '" /></div>' +
        '<div class="ufw-row"><div class="ufw-lab">介绍</div><textarea class="ufw-input" id="edDesc" rows="4" maxlength="2000">' + esc(it.desc || '') + '</textarea></div>' +
        '<div class="ufw-row"><div class="ufw-lab">功能特性（一行一条）</div><textarea class="ufw-input" id="edFeat" rows="4" maxlength="600">' + esc(feats) + '</textarea></div>' +
        '<button class="btn solid" id="edSave">保存资料</button>' +
        '<div class="ufw-msg" id="edMsg"></div>' +
        '</div>' +
        '<div class="ufw-sec"><div class="ufw-sec-t">换新版本固件</div>' +
          '<div class="ufw-desc">换固件必须先在这台设备上真烧一次，烧完才允许更新到社区，规则和首次上传一样。</div>' +
          '<div class="ufw-pick" id="edPick">' +
            '<div class="ufw-empty" id="edFwTxt">没选新固件（只改资料就不用选）</div>' +
            '<button class="btn ghost" id="edPickFw">从手机选择 .bin</button>' +
          '</div>' +
          '<button class="btn solid" id="edSwap" style="margin-top:10px">烧录新版本并更新</button>' +
        '</div>' +
        '<div class="ufw-form" style="padding-top:0">' +
          '<button class="btn ghost" id="edDel">删除这个固件</button>' +
        '</div>';

      var msg = document.getElementById('edMsg');
      function val(id2) { var e = document.getElementById(id2); return e ? e.value : ''; }
      function formNow() {
        return {
          name: val('edName'), cat: val('edCat'), ver: val('edVer'),
          desc: val('edDesc'), feat: val('edFeat')
        };
      }

      var save = document.getElementById('edSave');
      save.addEventListener('click', function () {
        var f = formNow();
        if (!String(f.name || '').trim()) { msg.textContent = '名称不能空'; return; }
        save.disabled = true;
        msg.textContent = '正在保存…';
        lanCall('postJson', {
          url: UFW_BASE + '/userfw/edit',
          body: JSON.stringify({
            id: it.id, token: a0.token, name: f.name.trim(), cat: f.cat,
            ver: f.ver, desc: f.desc, features: f.feat
          })
        }).then(function () {
          save.disabled = false;
          msg.textContent = '资料已保存';
          Native.toast('资料已更新');
        }).catch(function (e) {
          save.disabled = false;
          msg.textContent = '保存失败：' + ((e && e.message) || '网络异常');
        });
      });

      var pf = document.getElementById('edPickFw');
      if (pf) pf.addEventListener('click', function () {
        if (!window.Native || !Native.pickFile) { Native.toast('当前版本不支持选文件'); return; }
        ufwPickTarget = 'edit';
        Native.pickFile();
      });

      var sw = document.getElementById('edSwap');
      if (sw) sw.addEventListener('click', function () {
        if (!ufwEditFile || !ufwEditFile.path) { Native.toast('先点上面选一个新的 .bin'); return; }
        var f = formNow();
        if (!String(f.name || '').trim()) { Native.toast('名称不能空'); return; }
        window.__ufwEditPending = { id: it.id, form: f };
        Native.toast('先烧一次新固件，烧完自动更新');
        navigate({
          name: 'flash', mode: 'file', firmwareName: ufwEditFile.name,
          file: ufwEditFile, autoStart: true
        });
      });

      var del = document.getElementById('edDel');
      var delArmed = false;
      if (del) del.addEventListener('click', function () {
        if (!delArmed) {
          delArmed = true;
          del.textContent = '再点一次确认删除';
          setTimeout(function () { delArmed = false; if (del) del.textContent = '删除这个固件'; }, 5000);
          return;
        }
        del.disabled = true;
        lanCall('postJson', {
          url: UFW_BASE + '/userfw/delete',
          body: JSON.stringify({ id: it.id, token: a0.token })
        }).then(function () {
          Native.toast('已删除');
          navigate({ name: 'userfw' });
        }).catch(function (e) {
          del.disabled = false;
          Native.toast('删除失败：' + ((e && e.message) || '网络异常'));
        });
      });
    }).catch(function (e) {
      if (token === renderToken && box) box.innerHTML = emptyState('打不开', (e && e.message) || '网络异常');
    });
  }

  function renderUserFwUpload(token) {
    ufwCover = null;
    var ai = authGet();
    if (!ai || !ai.token) {
      view.innerHTML = subbar('上传固件') +
        '<div class="ufw-form">' +
          '<div class="ufw-lab">需要先登录</div>' +
          '<div class="ufw-desc">上传固件要登录；浏览、下载、烧录不用登录。</div>' +
          '<button class="btn solid" id="ufwNeedLogin">去登录 / 注册</button>' +
        '</div>';
      var nl = document.getElementById('ufwNeedLogin');
      if (nl) nl.addEventListener('click', function () { navigate({ name: 'login', from: 'userfw-upload' }); });
      return;
    }

    var nick = ((ai.user && ai.user.nick) || localStorage.getItem('m5:nick') || '');
    var draft = ufwDraftGet();
    var df = (draft && draft.form) || {};
    var burned = !!(draft && draft.burned);
    ufwFile = (draft && draft.path) ? { path: draft.path, name: draft.name || '', size: draft.size || 0 } : null;
    ufwPickTarget = '';
    var fwTxt = ufwFile ? ('已选：' + (ufwFile.name || '文件') + ' · ' + fmtSize(ufwFile.size)) : '没选固件文件';

    view.innerHTML = subbar('上传固件') +
      '<div class="ufw-form">' +
        '<div class="ufw-row"><div class="ufw-lab">固件文件</div>' +
          '<div id="ufwPick" class="ufw-pick">' +
            '<div class="ufw-empty" id="ufwFwTxt">' + esc(fwTxt) + '</div>' +
            '<button class="btn ghost" id="ufwPickFw">从手机选择 .bin</button>' +
          '</div></div>' +
        '<div class="ufw-row"><div class="ufw-lab">发布前验证</div>' +
          '<div class="ufw-pick" id="ufwBurnBox">' +
            '<div class="ufw-empty">点「发布」会先在这台设备上真实烧录一次，自动开始，烧完自动上传；' +
            '没烧成功就传不上去</div>' +
            '<div class="ufw-empty" id="ufwDev">正在识别本机设备…</div>' +
          '</div></div>' +
        '<div class="ufw-row"><div class="ufw-lab">名称</div><input class="ufw-input" id="ufwName" maxlength="40" value="' + esc(df.name || '') + '" placeholder="例如：小学四则运算学习机" /></div>' +
        '<div class="ufw-row"><div class="ufw-lab">作者（登录账号）</div><input class="ufw-input" id="ufwAuthor" maxlength="20" value="' + esc(nick) + '" readonly /></div>' +
        '<div class="ufw-row"><div class="ufw-lab">分类</div><select class="ufw-input" id="ufwCat">' +
          UFW_CATS.map(function (c) {
            return '<option' + ((df.cat || '工具') === c ? ' selected' : '') + '>' + esc(c) + '</option>';
          }).join('') + '</select></div>' +
        '<div class="ufw-row"><div class="ufw-lab">版本</div><input class="ufw-input" id="ufwVer" maxlength="20" value="' + esc(df.ver || '1.0') + '" /></div>' +
        '<div class="ufw-row"><div class="ufw-lab">介绍</div><textarea class="ufw-input" id="ufwDesc" rows="4" maxlength="2000" placeholder="这个固件是做什么的">' + esc(df.desc || '') + '</textarea></div>' +
        '<div class="ufw-row"><div class="ufw-lab">功能特性</div><textarea class="ufw-input" id="ufwFeat" rows="4" placeholder="一行一条，例如：支持 SD 卡存档">' + esc(df.feat || '') + '</textarea></div>' +
        '<div class="ufw-row"><div class="ufw-lab">封面图</div>' +
          '<div class="ufw-pick"><div class="ufw-empty">发布后在详情页点「设置封面图」，自己选一张 PNG / JPEG（10MB 以内）</div></div></div>' +
        '<div class="ufw-msg" id="ufwMsg"></div>' +
        '<button class="btn solid" id="ufwSubmit">发布到玩家社区</button>' +
      '</div>';

    var pick = document.getElementById('ufwPick');
    var pf = document.getElementById('ufwPickFw');
    if (pf) pf.addEventListener('click', function () {
      ufwPickTarget = 'fw';
      if (!window.Native || !Native.pickFile) { Native.toast('当前版本不支持选文件'); return; }
      Native.pickFile();
    });
    lanCall('deviceCode').then(function (r) {
      var dv = document.getElementById('ufwDev');
      if (dv && r && r.short) dv.textContent = '本机设备已识别：…' + r.short;
    }).catch(function () {
      var dv = document.getElementById('ufwDev');
      if (dv) dv.textContent = '本机设备识别失败，请重开 App 再试';
    });

    var btn = document.getElementById('ufwSubmit');
    if (btn) btn.addEventListener('click', function () {
      var msg = document.getElementById('ufwMsg');
      if (btn.disabled) return;
      var fwPath = ufwFile ? ufwFile.path : '';
      if (!fwPath) { if (msg) msg.textContent = '点上面的按钮从手机选一个 .bin 固件'; return; }
      var form = ufwFormRead();
      if (!String(form.name || '').trim()) { msg.textContent = '请填固件名称'; return; }
      var nm = ufwFile.name || '固件';
      var sz = ufwFile.size || 0;
      ufwDraftSet({ path: fwPath, name: nm, size: sz, burned: false, form: form, autoUpload: true });
      btn.disabled = true;
      if (msg) msg.textContent = '准备烧录，跳转后会自动开始，烧完自动上传';
      navigate({
        name: 'flash', mode: 'file', firmwareName: nm,
        file: { path: fwPath, name: nm, size: sz }, autoStart: true
      });
    });
  }

  window.__filePicked = function (path, name, size) {
    if (current().name === 'userfw-upload') {
      var tgt = ufwPickTarget || 'fw';
      ufwPickTarget = '';
      if (tgt === 'cover') ufwCoverSet(path, name, size); else ufwSetFw(path, name, size);
      return;
    }
    if (current().name === 'userfw-edit') {
      ufwPickTarget = '';
      ufwEditFile = { path: path, name: name || path, size: size || 0 };
      var et = document.getElementById('edFwTxt');
      if (et) et.textContent = '已选新固件：' + (name || path) + ' · ' + fmtSize(size || 0);
      return;
    }
    if (current().name !== 'home' && (!flashState || flashState.mode !== 'file' ||
        flashState.file || flashState.status !== 'idle')) return;
    var file = { path: path, name: name, size: size };
    if (current().name === 'home') {
      navigate({ name: 'flash', mode: 'file', firmwareName: file.name, file: file, autoStart: true });
    } else {
      flashState.file = file;
      flashState.firmwareName = file.name;
      flashState.autoStart = true;
      flashRender();
      flashReload(true);
    }
  };

  function fmtSize(n) {
    n = Number(n || 0);
    if (n >= 1048576) return (n / 1048576).toFixed(1) + ' MB';
    if (n >= 1024) return Math.round(n / 1024) + ' KB';
    return n + ' B';
  }

  /* ---------------- 本机固件详情 ---------------- */
  var libSel = { on: false, set: {} };

  function libSelCount() {
    var n = 0;
    for (var k in libSel.set) { if (libSel.set[k]) n++; }
    return n;
  }

  function libSelPaint() {
    var bar = document.getElementById('libSelBar');
    if (bar) bar.hidden = !libSel.on;
    var cnt = document.getElementById('libSelN');
    if (cnt) cnt.textContent = libSelCount();
    var rm = document.getElementById('libtRemove');
    if (rm) rm.disabled = libSelCount() === 0;
    var box = document.getElementById('libGrid');
    if (box) {
      var tiles = box.querySelectorAll('[data-act="lib-open"]');
      for (var i = 0; i < tiles.length; i++) {
        var f = tiles[i].getAttribute('data-file');
        if (libSel.set[f]) tiles[i].classList.add('picked');
        else tiles[i].classList.remove('picked');
        if (libSel.on) tiles[i].classList.add('selmode');
        else tiles[i].classList.remove('selmode');
      }
    }
    var btn = document.getElementById('libSelToggle');
    if (btn) btn.textContent = libSel.on ? '取消' : '选择';
  }

  function libSelToggle(file) {
    if (!file) return;
    libSel.on = true;
    libSel.set[file] = !libSel.set[file];
    libSelPaint();
  }

  function libSelPurge() {
    var files = [];
    for (var k in libSel.set) { if (libSel.set[k]) files.push(k); }
    if (!files.length) { Native.toast('先选固件'); return; }
    nativeApi('confirm', ['删除选中的 ' + files.length + ' 个固件？本地文件会被移除。']).then(function (r) {
      if (!r || !r.ok) return;
      var seq = Promise.resolve();
      files.forEach(function (f) {
        seq = seq.then(function () { return nativeApi('localFwDelete', [f]).catch(function () { }); });
      });
      return seq.then(function () {
        libSel = { on: false, set: {} };
        Native.toast('已删除 ' + files.length + ' 个');
        renderLocalFws(renderToken);
      });
    }).catch(function (e) { Native.toast((e && e.message) || '删除失败'); });
  }

  var LIB_CAT_LABEL = {
    'cat-game': '游戏', 'cat-ui': '界面与启动器', 'cat-tool': '工具',
    'cat-net': '网络', 'cat-media': '显示与媒体', 'cat-other': '本机'
  };

  function libTile(it) {
    var name = it.name || it.file || '本地固件';
    var ver = it.version ? ('v' + String(it.version).replace(/^v+/i, '')) : '';
    var cc = catClass(name);
    var cover = it.cover
      ? '<img loading="lazy" src="' + esc(it.cover) + '" alt="" onerror="this.remove()" />'
      : '<span class="grid-initials">' + esc(initials(name)) + '</span>';
    return '<div class="grid-card ' + cc + '" role="button" tabindex="0" data-act="lib-open"' +
      ' data-file="' + esc(it.file || '') + '" data-path="' + esc(it.path || '') +
      '" data-name="' + esc(name) + '" data-size="' + (it.size || 0) +
      '" data-version="' + esc(it.version || '') + '" data-author="' + esc(it.author || '') +
      '" data-cover="' + esc(it.cover || '') + '" data-ctime="' + (it.time || 0) +
      '" data-note="' + esc(it.note || '') + '" data-fwid="' + esc(it.firmwareId || '') + '">' +
        '<div class="grid-cover' + (it.cover ? '' : ' grid-cover-empty') + '">' + cover +
          (ver ? '<span class="grid-ver">' + esc(ver) + '</span>' : '') +
          '<button type="button" class="lib-tile-pick" data-act="libt-pick" data-file="' + esc(it.file || '') +
            '" aria-label="选择"></button>' +
        '</div>' +
        '<div class="grid-body">' +
          '<div class="grid-name">' + esc(name) + '</div>' +
          '<span class="grid-cat">' + esc(LIB_CAT_LABEL[cc] || '本机') + '</span>' +
          '<div class="grid-foot">' +
            '<span class="grid-author">' + esc(fmtSize(it.size)) + '</span>' +
            '<span class="grid-stats">' + esc(it.time ? dateFromMs(it.time) : '') + '</span>' +
          '</div>' +
        '</div>' +
        '<div class="lib-tile-acts">' +
          '<button type="button" class="lib-burn" data-act="lib-burn" data-path="' + esc(it.path || '') +
            '" data-name="' + esc(name) + '" data-size="' + (it.size || 0) +
            '" data-cover="' + esc(it.cover || '') + '" data-version="' + esc(it.version || '') +
            '" data-author="' + esc(it.author || '') + '">烧录</button>' +
          '<button type="button" class="lib-burn" data-act="lib-simulate" data-path="' + esc(it.path || '') +
            '" data-name="' + esc(name) + '">模拟</button>' +
        '</div></div>';
  }

  function renderLocalFws(token) {
    libSel = { on: false, set: {} };
    view.innerHTML =
      subbar('本机固件', '<button type="button" class="link-btn" id="libSelToggle" data-act="libt-mode">选择</button>') +
      '<div class="lib-page">' +
        '<div class="lib-selbar" id="libSelBar" hidden>' +
          '<span>已选 <b id="libSelN">0</b> 项</span>' +
          '<button type="button" class="lib-selbar-del" id="libtRemove" data-act="libt-remove">删除</button>' +
        '</div>' +
        '<div class="lib-page-lead">共 <b id="libPageCount">…</b> 个 · 点开看详情</div>' +
        '<div class="fw-grid" id="libGrid">' + loadingRow('读取本地固件') + '</div>' +
      '</div>';
    var tk = token || renderToken;
    nativeApi('localFwList', []).then(function (d) {
      if (tk !== renderToken) return;
      var files = (d && d.files) || [];
      libItems = files;
      var cnt = document.getElementById('libPageCount');
      if (cnt) cnt.textContent = files.length;
      var box = document.getElementById('libGrid');
      if (!box) return;
      box.innerHTML = files.length
        ? files.map(libTile).join('')
        : emptyState('还没有本机固件', '导入或下载的固件会保存在这里');
    }).catch(function () {
      var box2 = document.getElementById('libGrid');
      if (box2) box2.innerHTML = emptyState('读取失败', '无法访问本地固件目录');
    });
  }

  function renderLocalFw(token, route) {
    var f = route.file || {};
    var name = f.name || '本地固件';
    var ver = f.version ? 'v' + String(f.version).replace(/^v+/i, '') : '';
    var rows = [
      ['版本', ver || '未知'],
      ['大小', fmtSize(f.size)],
      ['导入时间', f.time ? dateFromMs(f.time) : '未知'],
      ['作者', f.author || '未知'],
      ['文件名', f.file || name],
      ['备注', route.note || '暂无备注']
    ];
    var meta = rows.map(function (r) {
      var cls = r[0] === '文件名' ? 'row-val fname' : 'row-val';
      return '<div class="list-row"><div><div>' + esc(r[0]) + '</div></div>' +
        '<span class="' + cls + '">' + esc(String(r[1])) + '</span></div>';
    }).join('');
    var cover = f.cover
      ? '<img src="' + esc(f.cover) + '" alt="" />'
      : '<div style="height:100%;display:grid;place-items:center;color:var(--text-3)">' + esc(initials(name)) + '</div>';
    view.innerHTML =
      subbar('固件详情', '') +
      '<div class="detail">' +
        '<div class="detail-head">' +
          '<div class="fw-cover-box">' + cover + '</div>' +
          '<div class="fw-main">' +
            '<div class="fw-name">' + esc(name) + '</div>' +
            '<div class="fw-sub">' + esc(ver || '本地固件') + (f.author ? ' · ' + esc(f.author) : '') + '</div>' +
          '</div>' +
        '</div>' +
        '<div class="group">' + meta + '</div>' +
        '<div class="lib-item-actions">' +
          '<button class="lib-burn" data-act="lib-burn" data-path="' + esc(f.path || '') +
            '" data-name="' + esc(name) + '" data-size="' + (f.size || 0) +
            '" data-cover="' + esc(f.cover || '') + '" data-version="' + esc(f.version || '') +
            '" data-author="' + esc(f.author || '') + '">烧录</button>' +
          '<button class="lib-burn" data-act="lib-simulate" data-path="' + esc(f.path || '') + '">模拟</button>' +
          '<button class="lib-burn" data-act="lib-note" data-file="' + esc(f.file || '') + '">备注</button>' +
          '<button class="lib-del" data-act="lib-del" data-file="' + esc(f.file || '') + '">' + icons.trash + '</button>' +
        '</div>' +
        '<div id="lfwExtra"></div>' +
      '</div>';

    paintLocalIntro(f.firmwareId || '', f.version || '', f.name || '');
  }

  /* 本机固件详情里补上社区那边的内容：下载/点赞、更新提示、固件介绍 */
  function paintLocalIntro(fid, localVer, fname) {
    var box = document.getElementById('lfwExtra');
    if (!box) return;

    function detail(id) { return api('/firmwares/' + encodeURIComponent(id)); }
    function byName() {
      var kw = String(fname || '').trim();
      if (!kw) return Promise.resolve(null);
      return api('/firmwares?pageSize=10&sort=LATEST&deviceId=' + ADV.id + '&keyword=' + encodeURIComponent(kw))
        .then(function (d) {
          var rows = (d && d.rows) || [];
          var low = kw.toLowerCase();
          var hit = null;
          rows.forEach(function (x) {
            if (!hit && String(x.firmwareName || '').toLowerCase() === low) hit = x;
          });
          if (!hit) rows.forEach(function (x) {
            if (!hit && String(x.firmwareName || '').toLowerCase().indexOf(low) >= 0) hit = x;
          });
          return hit ? detail(hit.firmwareId).catch(function () { return null; }) : null;
        }).catch(function () { return null; });
    }

    var first = fid ? detail(fid).catch(function () { return null; }) : Promise.resolve(null);

    first.then(function (fw) {
      if (fw && parseDesc(fw.firmwareDescription)) return fw;
      return byName().then(function (alt) { return alt || fw; });
    }).then(function (fw) {
      if (!box || document.getElementById('lfwExtra') !== box || !fw) return;
      var stat = fw.statistics || {};
      var live = (fw.currentVersion && fw.currentVersion.versionName) || '';
      var upd = '';
      if (live && localVer && live !== localVer) {
        upd = '<div class="group"><div class="list-row" data-act="fw" data-id="' + esc(fw.firmwareId || fid) + '">' +
          '<div><div>社区已发布新版本</div><div class="row-sub">本机 v' + esc(String(localVer).replace(/^v+/i, '') + ' · 线上 v' + String(live).replace(/^v+/i, '')) + '</div></div>' +
          '<span class="row-val">去看看 ›</span></div></div>';
      }
      var raw = parseDesc(fw.firmwareDescription) || '';
      var dl = Number(stat.downloadCount || 0), lk = Number(stat.likeCount || 0), cm = Number(stat.commentCount || 0);
      var stats = (dl || lk || cm)
        ? '<div class="group"><div class="list-row"><div>' +
            '<div class="stat-line" style="margin:0">' +
              '<span><b>' + fmt(dl) + '</b> 下载</span>' +
              '<span><b>' + fmt(lk) + '</b> 点赞</span>' +
              '<span><b>' + fmt(cm) + '</b> 评论</span>' +
            '</div></div></div></div>'
        : '';
      var intro = raw
        ? '<div class="section-title lsec">固件介绍</div>' +
          '<div class="detail-body lbody">' + md(raw) + '</div>'
        : '';
      box.innerHTML = upd + stats + intro;
    }).catch(function () { });
  }

  function renderFlash(token, route) {
    var state = {
      mode: route.mode || 'online',
      firmwareId: route.firmwareId,
      firmwareName: route.firmwareName || '固件',
      versions: route.versions || [],
      vIndex: 0,
      captcha: null,
      clicks: [],
      burnToken: null,
      file: route.file || null,
      cover: route.cover || '',
      version: route.version || '',
      author: route.author || '',
      devices: [],
      devIndex: -1,
      autoStart: !!route.autoStart,
      checkAutoFlash: false,
      phase: 'connect',
      canceling: false,
      chosenDevice: null,
      permissionRequest: null,
      askedDevice: null,
      scanning: false,
      rescan: false,
      progress: 0,
      written: 0,
      log: [],
      status: 'idle',
      __x: 1,
      message: '',
      busy: false
    };
    route.autoStart = false;
    flashState = state;

    view.innerHTML =
      subbar('烧录', '') +
      '<div class="flash-wrap"><div class="flash-card" id="flashCard">' + loadingRow('准备烧录环境') + '</div></div>';

    var card = document.getElementById('flashCard');

    function currentVersion() {
      return state.versions[state.vIndex] || null;
    }

    var PHASES = ['connect', 'erase', 'write', 'verify', 'restart'];
    var PHASE_LABELS = { connect: '连接', erase: '擦除', write: '写入', verify: '校验', restart: '重启' };

    function meterHtml(progress, wave) {
      var total = 24, filled = Math.round(progress / 100 * total), out = '';
      for (var i = 0; i < total; i++) {
        var cls = 'c' + (wave ? ' w' : i < filled ? ' on' : (i === filled ? ' cur' : ''));
        out += '<i class="' + cls + '"' + (wave ? ' style="animation-delay:' + (i * 45) + 'ms"' : '') + '></i>';
      }
      return '<div class="flash-meter' + (wave ? ' wave' : '') + '" role="progressbar" aria-valuenow="' + progress + '">' + out + '</div>';
    }

    function updateRunning(run) {
      var idx = PHASES.indexOf(state.phase);
      var title = run.querySelector('.flash-run-title');
      if (title) title.textContent = state.canceling ? '正在取消' : '正在' + (PHASE_LABELS[state.phase] || '');
      var meter = run.querySelector('.flash-meter');
      if (meter && state.phase === 'write') {
        var cells = meter.querySelectorAll('i');
        var filled = Math.round(state.progress / 100 * cells.length);
        for (var i = 0; i < cells.length; i++) {
          cells[i].className = 'c' + (i < filled ? ' on' : (i === filled ? ' cur' : ''));
        }
        var pct = run.querySelector('[data-k="pct"]');
        if (pct) pct.textContent = state.progress + '%';
        var size = run.querySelector('[data-k="size"]');
        if (size) size.textContent = fmtSize(state.written);
      }
      var log = run.querySelector('.flash-log');
      if (log && state.log.length) {
        var shown = Number(log.getAttribute('data-n') || 0);
        if (state.log.length > shown) {
          log.insertAdjacentHTML('beforeend', state.log.slice(shown).map(function (l) {
            return '<div>' + esc(l) + '</div>';
          }).join(''));
          log.setAttribute('data-n', state.log.length);
          if (log.children.length > 60) log.removeChild(log.firstChild);
          log.scrollTop = log.scrollHeight;
        }
      }
      var notice = run.querySelector('.notice');
      if (notice && state.message) {
        notice.textContent = state.canceling && state.status === 'flashing'
          ? '等待当前设备操作结束，请保持 USB 连接。' : state.message;
      }
    }

    function paint() {
      if (token !== renderToken || !card) return;
      var run = card.querySelector('.flash-run');
      if (run && state.status === 'flashing' && run.getAttribute('data-phase') === state.phase) {
        updateRunning(run);
        return;
      }
      var step = 1;
      if (state.mode === 'online') {
        if (state.file) step = 4;
        else if (state.burnToken) step = 3;
        else step = 1;
      } else {
        step = state.file ? 3 : 1;
      }
      var dots = '';
      var stages = state.mode === 'online' ? ['验证码', '下载', '连接', '写入'] : ['固件', '连接', '写入'];
      var reached = 0;
      if (state.mode === 'online') {
        reached = state.file ? 2 : (state.burnToken ? 1 : 0);
      } else {
        reached = state.file ? 1 : 0;
      }
      if (state.file) {
        if (state.status === 'flashing') reached += 1;
        else if (state.status === 'done') reached = stages.length;
      }
      dots = stages.map(function (label, i) {
        var cls = i < reached ? 'done' : (i === reached ? 'on' : '');
        return '<span class="dot ' + cls + '">' + (i + 1) + '</span>' +
          '<span style="' + (i === reached ? 'color:var(--text-2);font-weight:600' : '') + '">' + label + '</span>' +
          (i < stages.length - 1 ? '<span class="bar"></span>' : '');
      }).join('');
      var head = '<div class="flash-step">' + dots + '</div>';

      var body = '';

      if (state.mode === 'online') {
        body += '<div class="flash-title">选择版本</div><div class="ver-chips">' +
          (state.versions.length ? state.versions.map(function (v, i) {
            return '<button class="ver-chip' + (i === state.vIndex ? ' on' : '') +
              '" data-v="' + i + '">' + esc(v.versionName || 'v?') + '</button>';
          }).join('') : '<span class="flash-sub">读取中</span>') + '</div>';
      }

      window.__flashState = state;
      var again = '<button class="link-btn" data-f="refresh-captcha">换一张</button>';
      var undo = '<button class="link-btn" data-f="undo">撤销</button>';

      if (state.mode === 'online' && !state.burnToken) {
        if (!state.captcha) {
          body += '<div class="flash-title">验证为真人操作</div>' +
            '<div class="flash-sub">固件包受官方验证码保护，点击下方按钮获取验证码。</div>' +
            '<div style="margin-top:12px;display:flex">' + (state.busy ? '<button class="btn" style="flex:none;padding:0 22px" disabled>验证码获取中…</button>' : '<button class="btn" style="flex:none;padding:0 22px" data-f="captcha">获取验证码</button>') + '</div>';
          if (state.message) body += '<div class="notice warn">' + esc(state.message) + '</div>';
        } else {
          body += '<div class="flash-title">按顺序点击</div>' +
            '<div class="flash-sub">' + esc(String(state.captcha.instruction || '按提示顺序点击图中目标').replace(/^Click in order:\s*/i, '按顺序点击：')) + '</div>' +
            '<div class="captcha-box" id="captchaBox"><img src="' + state.captcha.captchaImage + '" alt="" />' +
            state.clicks.map(function (c, i) {
              return '<span class="captcha-pin" style="left:' + (c.x / state.captcha.width * 100) + '%;top:' +
                (c.y / state.captcha.height * 100) + '%">' + (i + 1) + '</span>';
            }).join('') + '</div>' +
            '<div class="captcha-tip"><span>' + state.clicks.length + ' / ' + (state.captcha.targetCount || 0) +
            (state.busy ? ' · 校验中' : '') + '</span><span>' + undo + again + '</span></div>';
          if (state.message) body += '<div class="notice warn">' + esc(state.message) + '</div>';
        }
      } else if (state.mode === 'online' && !state.file) {
        body += '<div class="flash-title">正在获取固件包</div>' +
          '<div class="flash-sub">验证通过，正在从官方下载 ' + esc((currentVersion() && currentVersion().binFileName) || '固件') + '…</div>' +
          '<div class="progress-track"><div class="progress-fill" style="width:100%;opacity:.35"></div></div>';
      } else if (state.mode === 'file' && !state.file) {
        body += '<div class="flash-title">选择本地固件</div>' +
          '<div class="flash-sub">选择适用于 Cardputer ADV 的整包 .bin（写入 0x00）。连接并授权 USB 后将自动烧录。</div>' +
          '<div style="margin-top:12px"><button class="btn ghost" style="flex:none;width:100%" data-f="pick">选择 .bin 文件</button></div>';
      }

      if (state.file) {
        var fwTitle = state.firmwareName || state.file.name;
        var fwVer = state.mode === 'online'
          ? ((currentVersion() && currentVersion().versionName) || '')
          : (state.version || '');
        var fwMeta = (fwVer ? 'v' + fwVer + ' · ' : '') + fmtSize(state.file.size) +
          (state.author ? ' · ' + state.author : '');
        body += '<div class="flash-fw">' +
          '<div class="flash-fw-thumb">' +
            '<span>' + esc(initials(fwTitle)) + '</span>' +
            (state.cover ? '<img src="' + esc(state.cover) + '" alt="" onerror="this.style.display=\'none\'" />' : '') +
          '</div>' +
          '<div class="flash-fw-main">' +
            '<div class="flash-fw-name">' + esc(fwTitle) + '</div>' +
            '<div class="flash-fw-meta">' + esc(fwMeta) + '</div>' +
          '</div>' +
          '<span class="flash-fw-tag">已就绪</span>' +
        '</div>';
        if (state.status !== 'flashing' && state.status !== 'done' && (state.burnToken || state.mode === 'file')) {
          if (state.autoStart) {
            var autoMessage = state.devices.length > 1 && state.devIndex < 0
              ? '检测到多个 USB 设备，点选要烧录的设备。'
              : '等待 USB 设备就绪，授权后自动烧录。';
            body += '<div class="notice">' + autoMessage +
              ' <button class="link-btn" data-f="cancel-auto">取消自动烧录</button></div>';
          }
          body += '<div class="flash-title">连接设备</div>' +
            '<div class="flash-sub">插上 USB-C 数据线即可，App 会自动识别设备并复位进入下载模式；系统弹出「允许访问 USB 设备」时点允许。若连不上，再按住 G0（BOOT）重插一次。</div>' +
            '<div id="usbList">' + (state.devices.length ? state.devices.map(function (d, i) {
              return '<div class="usb-row' + (i === state.devIndex ? ' on' : '') + '" data-dev="' + i + '">' +
                '<span class="usb-dot"></span><div style="flex:1;min-width:0">' +
                '<div style="font-weight:600;white-space:nowrap;overflow:hidden;text-overflow:ellipsis">' + esc(d.name) + '</div>' +
                '<div style="font-size:11px;color:var(--text-3);margin-top:2px">' +
                String(d.vendorId) + ':' + String(d.productId) + (d.native ? ' · 原生USB' : ' · 桥接') + (d.permission ? ' · 已授权' : ' · 待授权，点此授权') + '</div></div>' +
                (i === state.devIndex ? '<span class="tag brand">已选择</span>' : '') + '</div>';
            }).join('') : '<div class="flash-sub" style="margin-top:8px">未检测到 USB 串口设备</div>') + '</div>' +
            '<div class="captcha-tip"><span>' + (state.devices.length ? '已发现 ' + state.devices.length + ' 个设备' : '请插好数据线') +
            '</span><button class="link-btn" data-f="usb-refresh">刷新</button></div>';
        }
      }

      if (state.status === 'idle' && state.file && state.message) {
        body += '<div class="notice">' + esc(state.message) + '</div>';
      }
      if (state.status !== 'idle') {
        var labels = ['连接', '擦除', '写入', '校验', '重启'];
        var phaseIndex = PHASES.indexOf(state.phase);
        var isWriting = state.phase === 'write' && state.status === 'flashing';
        var statusText = state.status === 'done' ? '烧录完成' :
          state.canceling && state.status === 'flashing' ? '正在取消' :
          state.status === 'error' ? '烧录已停止' : '正在' + labels[phaseIndex];
        body += '<section class="flash-run" data-phase="' + esc(state.phase || '') + '" aria-label="烧录进度">' +
          '<div class="flash-run-title' + (state.status === 'flashing' ? ' run' : '') + '" role="status">' + statusText + '</div>';
        if (state.status === 'flashing') {
          body += '<ol class="flash-phases">' + labels.map(function (label, i) {
            return '<li class="' + (i < phaseIndex ? 'done' : '') + '"' +
              (i === phaseIndex ? ' aria-current="step"' : '') + '>' + label + '</li>';
          }).join('') + '</ol>';
        }
        if (isWriting) {
          body += meterHtml(state.progress, false) +
            '<div class="progress-meta"><span data-k="pct">' + state.progress + '%</span>' +
            '<span data-k="size">' + fmtSize(state.written) + '</span></div>';
        } else if (state.status === 'flashing') {
          body += meterHtml(0, true) +
            '<div class="progress-meta"><span>' + labels[phaseIndex] + ' · 进行中</span></div>';
        }
        if (state.message) {
          body += '<div class="notice ' + (state.status === 'error' ? 'warn' : '') + '">' +
            esc(state.canceling && state.status === 'flashing' ? '等待当前设备操作结束，请保持 USB 连接。' : state.message) + '</div>';
        }
        if (state.log.length) {
          var details = card.querySelector('.flash-details');
          body += '<details class="flash-details"' + (details && details.open ? ' open' : '') +
            '><summary>烧录日志</summary><div class="flash-log" data-n="' + state.log.length + '">' +
            state.log.slice(-12).map(function (l) {
              return '<div>' + esc(l) + '</div>';
            }).join('') + '</div></details>';
        }
        body += '</section>';
      }

      var footer = '';
      var canFlash = state.file && !state.autoStart && !state.permissionRequest && state.devIndex >= 0 && (state.status === 'idle' || state.status === 'error');
      if (canFlash) {
        footer = '<div class="cta" style="margin:14px 0 0"><button class="btn" data-f="start">' + (state.status === 'error' ? '重试烧录' : '开始烧录') + '</button></div>';
      } else if (state.status === 'flashing' && state.phase !== 'verify' && state.phase !== 'restart') {
        footer = '<div class="cta" style="margin:14px 0 0"><button class="btn ghost" data-f="abort"' +
          (state.canceling ? ' disabled>正在取消…' : '>取消烧录') + '</button></div>';
      } else if (state.status === 'done') {
        footer = '<div class="cta" style="margin:14px 0 0"><button class="btn" data-f="again">再刷一个</button></div>';
      }
      if (state.mode === 'online' && state.file && !state.burnToken) {
        footer = '';
      }

      card.innerHTML = head + body + footer +
        '<div class="notice" style="margin-top:12px">烧录和重启期间请保持 USB 连接。如果按住了 G0（BOOT），进入下载模式后请松开。</div>';
      bind();
    }

    function bind() {
      Array.prototype.forEach.call(card.querySelectorAll('[data-v]'), function (el) {
        el.addEventListener('click', function () {
          if (state.busy || state.status === 'flashing') return;
          state.vIndex = Number(el.getAttribute('data-v'));
          state.captcha = null;
          state.clicks = [];
          state.burnToken = null;
          state.file = null;
          state.message = '';
          paint();
        });
      });
      Array.prototype.forEach.call(card.querySelectorAll('[data-dev]'), function (el) {
        el.addEventListener('click', function () {
          if (state.status === 'flashing' || state.permissionRequest) return;
          var dev = state.devices[Number(el.getAttribute('data-dev'))];
          if (!dev) return;
          state.chosenDevice = dev.id;
          state.askedDevice = null;
          state.message = '';
          loadDevices(true);
        });
      });
      var box = card.querySelector('#captchaBox');
      if (box) {
        box.addEventListener('click', function (e) {
          var cap = state.captcha;
          if (!cap || state.busy) return;
          if (state.clicks.length >= (cap.targetCount || 0)) return;
          var rect = box.getBoundingClientRect();
          var x = Math.max(0, Math.min(cap.width, Math.round((e.clientX - rect.left) / rect.width * cap.width)));
          var y = Math.max(0, Math.min(cap.height, Math.round((e.clientY - rect.top) / rect.height * cap.height)));
          state.clicks.push({ x: x, y: y });
          paint();
          if (state.clicks.length >= (cap.targetCount || 0)) {
            verify();
          }
        });
      }
      Array.prototype.forEach.call(card.querySelectorAll('[data-f]'), function (el) {
        el.addEventListener('click', function () {
          var f = el.getAttribute('data-f');
          if (f === 'captcha') fetchCaptcha();
          else if (f === 'refresh-captcha') { state.clicks = []; fetchCaptcha(); }
          else if (f === 'undo') { state.clicks.pop(); state.message = ''; paint(); }
          else if (f === 'usb-refresh') loadDevices();
          else if (f === 'cancel-auto') {
            state.autoStart = false;
            state.message = '已取消自动烧录，可手动开始';
            paint();
          }
          else if (f === 'start') selectAndStart();
          else if (f === 'simulate' && state.file && state.status !== 'flashing') {
            lanSimulate(state.file.path);
          }
          else if (f === 'abort' && !state.canceling && state.status === 'flashing') {
            state.canceling = true;
            Native.flashAbort();
            paint();
          }
          else if (f === 'again') resetAll();
          else if (f === 'pick') Native.pickFile();
        });
      });
    }

    function resetAll() {
      state.autoStart = false;
      state.checkAutoFlash = false;
      state.chosenDevice = null;
      state.askedDevice = null;
      state.firmwareName = state.mode === 'file' ? '本地固件' : state.firmwareName;
      state.captcha = null;
      state.clicks = [];
      state.burnToken = null;
      state.file = null;
      state.progress = 0;
      state.written = 0;
      state.log = [];
      state.status = 'idle';
      state.message = '';
      state.devices = [];
      state.devIndex = -1;
      paint();
    }

    function ensureVersions() {
      if (state.versions.length) return Promise.resolve(state.versions);
      if (!state.versionsPromise) {
        state.versionsPromise = api('/firmwares/' + encodeURIComponent(state.firmwareId) + '/versions')
          .then(function (d) {
            state.versions = d.data || [];
            return state.versions;
          });
      }
      return state.versionsPromise;
    }

    function fetchCaptcha() {
      state.busy = true;
      state.message = '';
      paint();
      ensureVersions().then(function () {
        var v = currentVersion();
        if (!v) throw new Error('版本读取失败');
        return nativeApi('captchaStart', [state.firmwareId, v.versionId]);
      }).then(function (d) {
        state.captcha = d;
        state.clicks = [];
        state.busy = false;
        paint();
      }).catch(function (e) {
        state.busy = false;
        state.message = e.message || '验证码获取失败';
        paint();
      });
    }

    function verify() {
      var cap = state.captcha;
      if (!cap) return;
      state.busy = true;
      paint();
      nativeApi('captchaVerify', [cap.captchaToken, JSON.stringify(state.clicks)]).then(function (d) {
        state.busy = false;
        state.burnToken = d.captchaToken || d.burnToken || d.token;
        if (!state.burnToken) {
          state.message = '验证未通过，请重新获取验证码';
          state.clicks = [];
          paint();
          return;
        }
        paint();
        download();
      }).catch(function (e) {
        state.busy = false;
        state.message = e.message || '验证未通过';
        state.clicks = [];
        paint();
      });
    }

    function download() {
      var v = currentVersion();
      if (wifiBlocked()) {
        state.busy = false;
        state.message = '已开启「仅 Wi-Fi 下载」，当前是移动网络';
        paint();
        return;
      }
      state.progress = 0;
      nativeApi('download', [state.firmwareId, v.versionId, state.burnToken, v.binFileName || (state.firmwareName + '.bin')])
        .then(function (d) {
          state.file = { path: d.path, name: d.name, size: d.size };
          registerLocal(d.name, {
            name: state.firmwareName,
            version: (v && v.versionName) || '',
            cover: state.cover || '',
            author: state.author || '',
            firmwareId: state.firmwareId || '',
            source: 'download'
          });
          paint();
          if (route.simulate && flashState === state) {
            route.simulate = false;
            lanSimulate(state.file.path);
          } else {
            loadDevices(true);
          }
        }).catch(function (e) {
          state.message = e.message || '固件下载失败';
          state.burnToken = null;
          paint();
        });
    }

    function loadDevices(autoAsk) {
      if (flashState !== state || state.status === 'flashing') return;
      if (state.scanning) { state.rescan = true; return; }
      state.scanning = true;
      nativeApi('usbList', []).then(function (d) {
        state.scanning = false;
        if (flashState !== state || state.status === 'flashing') return;
        if (state.rescan) {
          state.rescan = false;
          loadDevices(true);
          return;
        }
        state.devices = d.devices || [];
        state.devIndex = state.devices.findIndex(function (device) { return device.id === state.chosenDevice; });
        if (state.devIndex < 0 && !state.chosenDevice && (!state.autoStart || state.devices.length === 1)) {
          state.devIndex = state.devices.findIndex(function (device) { return device.permission; });
          if (state.devIndex < 0 && state.devices.length) state.devIndex = 0;
        }
        var dev = state.devices[state.devIndex];
        if (!dev && state.chosenDevice && !state.permissionRequest) {
          state.chosenDevice = null;
          state.autoStart = false;
          state.message = '所选 USB 设备已断开，请重新选设备后开始烧录';
        }
        paint();
        if (!state.file || !dev || state.permissionRequest || state.status === 'done') return;
        if (state.autoStart) {
          state.chosenDevice = dev.id;
          if (dev.permission) start(dev);
          else askPermission(dev, false);
        } else if (autoAsk && !dev.permission && state.askedDevice !== dev.id) {
          askPermission(dev, false);
        }
      }).catch(function () {
        state.scanning = false;
        state.rescan = false;
      });
    }

    function askPermission(dev, startAfterGrant) {
      if (state.permissionRequest) return;
      state.permissionRequest = dev.id;
      state.askedDevice = dev.id;
      state.message = '请在系统弹窗里点「允许」…';
      paint();
      nativeApi('usbPermission', [dev.id]).then(function (d) {
        if (flashState !== state) return;
        state.permissionRequest = null;
        if (d && d.granted) {
          state.message = 'USB 权限已授予';
          if (startAfterGrant) start(dev);
          else loadDevices(true);
        } else {
          state.autoStart = false;
          state.message = '未授予 USB 权限，点设备行可重新授权';
          paint();
        }
      }).catch(function (e) {
        if (flashState !== state) return;
        state.permissionRequest = null;
        state.autoStart = false;
        state.message = e.message || 'USB 授权失败';
        paint();
      });
    }

    function selectAndStart() {
      var dev = state.devices[state.devIndex];
      if (!dev || state.permissionRequest) return;
      if (dev.permission) start(dev);
      else askPermission(dev, true);
    }

    function start(dev) {
      if (flashState !== state || !state.file ||
          (state.status !== 'idle' && state.status !== 'error')) return;
      state.checkAutoFlash = state.checkAutoFlash || state.autoStart;
      state.autoStart = false;
      state.status = 'flashing';
      state.phase = 'connect';
      state.canceling = false;
      state.progress = 0;
      state.written = 0;
      state.log = [];
      state.message = '正在连接设备引导程序…';
      paint();
      try {
        lanReport('flash', (state.file && (state.file.name || state.file.file)) || '');
        Native.flash(dev.id, state.file.path, state.checkAutoFlash);
      } catch (e) {
        state.status = 'error';
        state.message = e.message || '启动烧录失败';
        paint();
      }
    }

    flashRender = paint;
    flashReload = loadDevices;
    if (usbTimer) clearInterval(usbTimer);
    usbTimer = setInterval(function () {
      if (flashState !== state) { clearInterval(usbTimer); usbTimer = null; return; }
      if (state.status === 'flashing') return;
      if (!state.file || state.permissionRequest || state.scanning) return;
      var cur = state.devices[state.devIndex];
      if (state.devices.length && cur && cur.permission) return;   // 已就绪就不打扰
      loadDevices(true);
    }, 1500);

    // 初始化
    if (state.mode === 'online' && state.versions.length === 0) {
      api('/firmwares/' + encodeURIComponent(state.firmwareId) + '/versions').then(function (d) {
        state.versions = d.data || [];
        if (route.versionId) {
          state.versions.forEach(function (v, i) {
            if (v.versionId === route.versionId) state.vIndex = i;
          });
        }
        paint();
      }).catch(function (e) {
        state.message = e.message || '版本读取失败';
        paint();
      });
    }
    paint();
    if (state.file) loadDevices(true);
  }

  /* ---------------- 事件 ---------------- */
  document.addEventListener('click', function (e) {
    var el = e.target.closest('[data-act]');
    if (!el) return;
    var act = el.getAttribute('data-act');

    if (act === 'nav') {
      var route = el.getAttribute('data-route');
      navigate({ name: route });
      return;
    }

    if (act === 'rmd-close') { closeReminder(true); return; }
    if (act === 'rmd-notice') { closeReminder(true); navigate({ name: 'notice' }); return; }
    if (act === 'rmd-update') { closeReminder(false); navigate({ name: 'settings-update' }); return; }
    if (act === 'rmd-back') { if (window.m5back && window.m5back()) return; navigate({ name: 'mine' }); return; }

    if (act === 'open-admin') {
      openAdminPanel();
      return;
    }
    if (act === 'tab') {
      var key = el.getAttribute('data-key');
      var r = tabRoutes[key];
      if (!r) { r = { name: key }; tabRoutes[key] = r; }
      delete r._scroll;
      navigate(r, true);
      return;
    }
    if (act === 'back') {
      window.m5back();
      return;
    }
    if (act === 'tr-toggle') {
      toggleTranslate();
      return;
    }
    if (act === 'desc-toggle') {
      var desc = document.getElementById('fwDesc');
      if (desc) {
        var clamped = desc.classList.toggle('clamp');
        el.textContent = clamped ? '展开全文' : '收起';
      }
      return;
    }
    if (act === 'mw-burn') {
      if (mwBusy) return;
      mwBusy = true;
      Native.toast('正在下载汉化固件（1.5MB）…');
      lanCall('downloadUrl', { url: MW_FW.url, name: MW_FW.name }).then(function (r) {
        mwBusy = false;
        if (!r || !r.path) { Native.toast('下载失败'); return; }
        registerLocal(r.name, {
          name: MW_FW.title, version: MW_FW.version,
          firmwareId: 'cnlauncher01', source: 'site'
        });
        lanReport('download', MW_FW.title + ' ' + MW_FW.version);
        navigate({
          name: 'flash', mode: 'file', firmwareName: r.name,
          file: { path: r.path, name: r.name, size: r.size }, autoStart: true
        });
      }).catch(function (e) {
        mwBusy = false;
        Native.toast('下载失败：' + (e.message || '网络异常'));
      });
      return;
    }
    if (act === 'ufw-open') {
      navigate({ name: 'userfw-fw', id: el.getAttribute('data-id') });
      return;
    }
    if (act === 'fw') {
      lanReport('detail', el.getAttribute('data-name') || el.getAttribute('data-id') || '');
      navigate({ name: 'firmware', id: el.getAttribute('data-id') });
      return;
    }
    if (act === 'device' || act === 'adv-all') {
      navigate({
        name: 'browse',
        title: '全部固件',
        deviceId: ADV.id,
        sort: 'MOST_DOWNLOADED'
      });
      return;
    }
    if (act === 'burn' || act === 'community-simulate') {
      var info = act === 'burn' ? el : el.parentNode.querySelector('[data-act="burn"]');
      navigate({
        name: 'flash',
        mode: 'online',
        simulate: act === 'community-simulate',
        firmwareId: info.getAttribute('data-id'),
        firmwareName: info.getAttribute('data-name'),
        cover: info.getAttribute('data-cover') || '',
        author: info.getAttribute('data-author') || ''
      });
      return;
    }
    if (act === 'dev-refresh') {
      nativeApi('usbList', []).then(function (d) {
        paintDev(d.devices || []);
        Native.toast((d.devices || []).length ? '已连接 ' + d.devices[0].name : '未检测到设备');
      }).catch(function () { });
      return;
    }
    if (act === 'copy-console-ai') {
      copyWithFeedback(el, consoleAiPrompt);
      return;
    }
    if (act === 'copy-console-flags' || act === 'copy-console-example') {
      copyWithFeedback(el, act === 'copy-console-flags' ? consoleUsbFlags : consoleLogExample);
      return;
    }
    if (act === 'bin-emulator') {
      lanReport('emulator', 'esp-emulator');
      Native.open('https://espressif.github.io/esp-emulator/');
      return;
    }
    if (act === 'open-fae') {
      lanReport('fae', 'chat.m5stack.com');
      Native.open('https://chat.m5stack.com/');
      return;
    }
    if (act === 'serial-console') {
      lanReport('serial', '串口控制台');
      navigate({ name: 'console' });
      return;
    }
    if (act === 'copy-firmware-skill') {
      copyWithFeedback(el, firmwareDevelopmentPrompt());
      return;
    }
    if (act === 'copy-assistant-mcp') {
      copyWithFeedback(el, assistantMcp);
      return;
    }
    if (act === 'assistant-copy') {
      copyWithFeedback(el, assistantInstall);
      return;
    }
    if (act === 'lib-import') {
      lanReport('import', '本机固件导入');
      Native.pickFile();
      return;
    }
    if (act === 'libt-pick') { libSelToggle(el.getAttribute('data-file')); return; }
    if (act === 'libt-mode') {
      libSel.on = !libSel.on;
      if (!libSel.on) libSel.set = {};
      libSelPaint();
      return;
    }
    if (act === 'libt-remove') { libSelPurge(); return; }
    if (act === 'lib-open') {
      if (libSel.on) { libSelToggle(el.getAttribute('data-file')); return; }
      lanReport('detail', el.getAttribute('data-name') || '本地固件');
      navigate({
        name: 'local-fw',
        file: {
          path: el.getAttribute('data-path') || '',
          file: el.getAttribute('data-file') || '',
          name: el.getAttribute('data-name') || '本地固件',
          size: Number(el.getAttribute('data-size') || 0),
          version: el.getAttribute('data-version') || '',
          author: el.getAttribute('data-author') || '',
          cover: el.getAttribute('data-cover') || '',
          firmwareId: el.getAttribute('data-fwid') || '',
          time: Number(el.getAttribute('data-ctime') || 0)
        },
        note: el.getAttribute('data-note') || ''
      });
      return;
    }
    if (act === 'lib-burn') {
      lanReport('burn_open', el.getAttribute('data-name') || '本地固件');
      navigate({
        name: 'flash',
        mode: 'file',
        firmwareName: el.getAttribute('data-name') || '本地固件',
        file: {
          path: el.getAttribute('data-path'),
          name: el.getAttribute('data-name') || 'local.bin',
          size: Number(el.getAttribute('data-size') || 0)
        },
        cover: el.getAttribute('data-cover') || '',
        version: el.getAttribute('data-version') || '',
        author: el.getAttribute('data-author') || ''
      });
      return;
    }
    if (act === 'lib-simulate') {
      lanSimulate(el.getAttribute('data-path'));
      return;
    }
    if (act === 'lib-note') {
      nativeApi('editLocalFwNote', [el.getAttribute('data-file')]).then(function (r) {
        if (r && r.ok && current().name === 'home') refreshLib();
      }).catch(function (e) { Native.toast(e.message || '备注保存失败'); });
      return;
    }
    if (act === 'lib-export') {
      lanReport('export', '本地固件打包');
      try {
        Native.exportFirmwareZip();
        Native.toast('正在打包，完成后在下载目录');
      } catch (e) {
        Native.toast('导出失败：' + (e.message || '未知错误'));
      }
      return;
    }
    if (act === 'lib-clean') {
      nativeApi('localFwList', []).then(function (d) {
        var items = d.files || [];
        var used = {};
        flashReco().forEach(function (r) { used[r.id] = 1; used[r.name] = 1; });
        var stale = items.filter(function (it) {
          var t = Number(it.time || 0);
          return t && (Date.now() - t) > 30 * 864e5 && !used[it.firmwareId] && !used[it.name];
        });
        if (!stale.length) { Native.toast('没有 30 天以上没动过的固件'); return; }
        var bytes = 0;
        stale.forEach(function (it) { bytes += Number(it.size || 0); });
        nativeApi('confirm', ['清理 ' + stale.length + ' 个超过 30 天未使用的固件？约释放 ' + fmtSize(bytes) + '。'])
          .then(function (r) {
            if (!r || !r.ok) return;
            var chain = Promise.resolve();
            stale.forEach(function (it) {
              chain = chain.then(function () {
                return nativeApi('localFwDelete', [it.file]).catch(function () { });
              });
            });
            chain.then(function () {
              lanReport('clean', '清理 ' + stale.length + ' 个');
              Native.toast('已清理 ' + stale.length + ' 个');
              render();
            });
          });
      }).catch(function (e) { Native.toast(e.message || '读取固件失败'); });
      return;
    }
    if (act === 'toggle-wifi') {
      var w = localStorage.getItem('m5:wifiOnly') !== '0' ? '0' : '1';
      localStorage.setItem('m5:wifiOnly', w);
      render();
      return;
    }
    if (act === 'do-update') {
      openApkLink(openExternalLink);
      return;
    }
    if (act === 'check-update') {
      var subEl = document.getElementById('stUpdSub');
      var valEl = document.getElementById('stUpdVal');
      if (valEl) valEl.textContent = '检查中…';
      callNative('get', SITE_INDEX).then(function (r) {
        var app = (r && r.data && r.data.app) || {};
        var v = app.versionName || '';
        if (v && verNewer(v, APP_VER)) {
          if (valEl) valEl.textContent = 'v' + v + ' 可更新';
          if (subEl) subEl.textContent = '新版本已发布，往下看说明';
          var card = document.getElementById('updCard');
          if (card) {
            card.style.display = '';
            card.innerHTML = '<div class="group" style="padding:14px 16px">' +
              '<div style="display:flex;align-items:center;gap:8px"><b style="font-size:15px">新版本 v' + esc(v) + '</b>' +
              '<span style="font-size:12px;color:var(--text-3)">当前 v' + esc(APP_VER) + '</span></div>' +
              '<div style="white-space:pre-wrap;font-size:13px;line-height:1.75;color:var(--text-2);margin-top:10px">' + esc(app.note || '点击下方按钮前往下载页更新。') + '</div>' +
              '<button class="pp-btn primary" style="width:100%;height:44px;margin-top:14px" data-act="do-update" onclick="window.__m5dl()">立即更新</button>' +
              '</div>';
          }
        } else {
          if (valEl) valEl.textContent = '已是最新';
          if (subEl) subEl.textContent = '当前 v' + APP_VER + (v ? ' · 服务器 v' + v : '');
        }
      }).catch(function () {
        if (valEl) valEl.textContent = '检查失败';
        Native.toast('连不上更新服务器');
      });
      return;
    }
    if (act === 'log-copy') {
      var idx = Number(el.getAttribute('data-i'));
      var rec = flashLogs()[idx];
      if (!rec) return;
      var txt = (rec.name || '固件') + (rec.ver ? ' v' + rec.ver : '') + '\n' +
        logTime(rec.at) + ' · ' + (rec.status === 'error' ? '失败' : '完成') + '\n\n' +
        (rec.log || []).join('\n');
      copyWithFeedback(el, txt);
      return;
    }
    if (act === 'logs-clear') {
      nativeApi('confirm', ['清空全部烧录记录？本地日志会被删除。']).then(function (r) {
        if (!r || !r.ok) return;
        localStorage.removeItem('m5:flashLogs');
        render();
      });
      return;
    }
    if (act === 'lib-del') {
      var file = el.getAttribute('data-file');
      var item = null;
      for (var li = 0; li < libItems.length; li++) {
        if (libItems[li].file === file) { item = libItems[li]; break; }
      }
      nativeApi('confirm', ['删除「' + ((item && item.name) || file) + '」？本地文件会被移除。']).then(function (r) {
        if (!r || !r.ok) return;
        return nativeApi('localFwDelete', [file]).then(function () {
          Native.toast('已删除');
          lanNote('删除 ' + delName);
          lanReport('file_delete', delName);
          refreshLib();
        });
      }).catch(function (e) { Native.toast(e.message || '删除失败'); });
      return;
    }
    if (act === 'flash-local-file') {
      lanReport('burn_open', '本地固件');
      navigate({ name: 'flash', mode: 'file', firmwareName: '本地固件' });
      return;
    }
    if (act === 'category') {
      navigate({
        name: 'browse',
        title: el.getAttribute('data-name'),
        categoryId: el.getAttribute('data-id'),
        deviceId: ADV.id,
        sort: 'MOST_DOWNLOADED'
      });
      return;
    }
    if (act === 'open-url') {
      lanReport('open_url', el.getAttribute('data-url') || '');
      Native.open(el.getAttribute('data-url'));
      return;
    }
    if (act === 'mine') {
      var k = el.getAttribute('data-key');
      if (k === 'open-site') Native.open(SITE + '/');
      else if (k === 'flash-local') navigate({ name: 'flash', mode: 'file', firmwareName: '本地固件' });
      else if (k === 'clear-cache') {
        Native.clearCache();
        memCache.clear();
        setTimeout(paintMineStats, 400);
      }
      else if (k === 'about') { Native.open('https://m5.local/about'); }
      return;
    }
    if (act === 'open-url') {
      var u = el.getAttribute('data-url');
      if (u) Native.open(u);
      return;
    }
    if (act === 'lan-connect') {
      lanConnect();
      return;
    }
    if (act === 'lan-open') {
      lanSaveInputs();
      if (!lanState.ip) { Native.toast('先填设备地址'); return; }
      lanReport('lan_webui', lanState.ip);
      Native.open('http://' + lanState.ip + '/');
      return;
    }
    if (act === 'lan-diag') {
      lanState.msg = '正在连后台…';
      lanPaint();
      lanCall('check', {}).then(function (d) {
        lanState.msg = d && d.ok
          ? '后台连通正常（' + (String(d.body || '').indexOf('https') === 0 ? 'HTTPS' : 'HTTP 80 端口') + '）'
          : '连不上后台：' + ((d && (d.err || ('HTTP ' + d.code))) || '未知原因');
        lanNote('自检 ' + (d && d.ok ? 'OK' : 'FAIL'));
        lanPaint();
      }).catch(function (e) {
        lanState.msg = '连不上后台：' + (e.message || '未知原因');
        lanPaint();
      });
      return;
    }
    if (act === 'lan-tab') {
      lanState.tab = el.getAttribute('data-tab') || 'link';
      render();
      return;
    }
    if (act === 'lan-parts') {
      lanCall('partitions', { ip: lanState.ip }).then(function (d) {
        lanState.parts = d.data || null;
      }).then(lanPaint).catch(function (e) { Native.toast(e.message || '读分区失败'); });
      return;
    }
    if (act === 'lan-refresh') {
      if (!(lanState.conn && lanState.conn.online)) { lanConnect(); return; }
      Promise.all([
        lanListFiles(lanState.ip),
        lanCall('partitions', { ip: lanState.ip }).then(function (d) { lanState.parts = d && d.data || null; }).catch(function () { })
      ]).then(lanPaint);
      return;
    }
    if (act === 'lan-boot') {
      var label = el.getAttribute('data-label');
      if (!label) return;
      lanCall('bootApp', { ip: lanState.ip, label: label }).then(function (d) {
        Native.toast((d && d.message) || '已切到该系统');
        lanNote('启动 ' + label);
        lanReport('lan_boot', label);
        lanConnect();
      }).catch(function (e) { Native.toast(e.message || '启动失败'); });
      return;
    }
    if (act === 'lan-del') {
      var delName = el.getAttribute('data-name');
      nativeApi('confirm', ['删除设备上的「' + delName + '」？']).then(function (r) {
        if (!r || !r.ok) return;
        return lanCall('deleteFile', { ip: lanState.ip, name: '/' + delName }).then(function () {
          Native.toast('已删除');
          return lanListFiles(lanState.ip);
        }).then(lanPaint);
      }).catch(function (e) { Native.toast(e.message || '删除失败'); });
      return;
    }
    if (act === 'lan-push') {
      var path = el.getAttribute('data-path');
      var pname = el.getAttribute('data-name') || 'firmware.bin';
      if (!path) { Native.toast('找不到本机文件'); return; }
      if (!(lanState.conn && lanState.conn.online)) { Native.toast('先在链路页连接设备'); lanState.tab = 'link'; render(); return; }
      nativeApi('confirm', ['把「' + pname + '」推到设备 SD 卡？']).then(function (r) {
        if (!r || !r.ok) return;
        lanState.pct = 0;
        lanState.pushName = pname;
        lanPaint();
        return lanCall('pushFile', { ip: lanState.ip, path: path, name: pname, folder: '/' }).then(function (d) {
          lanState.pct = -1;
          Native.toast('已推到 SD 卡（' + fmtSize(d && d.bytes) + '）');
          lanNote('推送 ' + pname);
          lanReport('lan_push', pname);
          return lanListFiles(lanState.ip);
        }).then(lanPaint).catch(function (e) {
          lanState.pct = -1;
          lanPaint();
          Native.toast(e.message || '推送失败');
        });
      });
      return;
    }
    if (act === 'lan-reboot') {
      nativeApi('confirm', ['重启设备？当前会话会断开。']).then(function (r) {
        if (!r || !r.ok) return;
        return lanCall('reboot', { ip: lanState.ip }).then(function () {
          lanState.conn = null;
          lanState.msg = '已发送重启命令';
          lanNote('重启命令已发送');
          lanReport('lan_reboot', lanState.ip);
          lanPaint();
        });
      }).catch(function (e) { Native.toast(e.message || '重启失败'); });
      return;
    }
    if (act === 'my-server') {
      navigate({ name: 'notice' });
      return;
    }
    if (act === 'feedback') {
      Native.open('https://m5.local/feedback');
      return;
    }
    if (act === 'copy-sha') {
      copyWithFeedback(el, String(el.getAttribute('data-sha') || ''));
      return;
    }
    if (act === 'copy-douyin') {
      copyWithFeedback(el, '46237530700');
      return;
    }
    if (act === 'toggle-zh') {
      var autoNext = (localStorage.getItem('m5:autoZh') === '1') ? '0' : '1';
      try { localStorage.setItem('m5:autoZh', autoNext); } catch (e) { }
      render();
      return;
    }
    if (act === 'set-theme' || act === 'toggle-theme') {
      var next = act === 'set-theme'
        ? (el.getAttribute('data-key') || 'light')
        : ((localStorage.getItem('theme') || 'light') === 'dark' ? 'light' : 'dark');
      applyTheme(next);
      render();
      return;
    }
    if (act === 'recent') {
      var input = document.getElementById('searchInput');
      if (input) {
        input.value = el.getAttribute('data-kw');
        input.dispatchEvent(new Event('input'));
      }
      return;
    }
    if (act === 'recent-clear') {
      localStorage.removeItem('recent');
      render();
      return;
    }
    if (act === 'search-clear') {
      var inp = document.getElementById('searchInput');
      if (inp) { inp.value = ''; inp.dispatchEvent(new Event('input')); inp.focus(); }
      return;
    }
    if (act === 'search-cancel') {
      var s = document.getElementById('searchInput');
      if (s) s.blur();
      return;
    }
  });

  var deviceCache = null;
  function findDevice(slug) {
    if (!deviceCache) return null;
    for (var i = 0; i < deviceCache.length; i++) {
      if (deviceCache[i].deviceSlug === slug) return deviceCache[i];
    }
    return null;
  }
  api('/devices').then(function (d) { deviceCache = d.data; }).catch(function () { });
  apiCache('/devices').then(function (d) { if (d && d.data) deviceCache = d.data; });

  /* ---------------- 主题 ---------------- */
  function applyTheme(theme) {
    document.documentElement.setAttribute('data-theme', theme);
    localStorage.setItem('theme', theme);
    try { Native.setTheme(theme === 'dark' ? 'dark' : 'light'); } catch (e) { }
  }
  try { if (localStorage.getItem('theme') !== 'light') localStorage.setItem('theme', 'light'); } catch (e) { }
  applyTheme('light');

  /* ---------------- 隐私政策 ---------------- */
  var PRIVACY_UPDATED = '2026-12-04';
  var PRIVACY_SECTIONS = [
    ['一、适用范围与主体',
     '本政策适用于 M5Burner（以下称“本应用”）。本应用由个人开发者独立开发与维护，通过自建站点与官方渠道分发，官方抖音号 Whitesmith。使用本应用前，请确认你已阅读并理解本政策。'],
    ['二、我们收集的信息',
     '1. 设备与运行信息：设备型号、设备品牌、系统版本、应用版本号、安装包签名指纹、IP 地址。\n' +
     '2. 设备标识：首次启动时在本地生成的一串随机编号（不含手机号、IMEI、MAC），用于区分不同设备、避免同一台机器被重复计数。\n' +
     '3. 使用记录：烧录、下载、模拟运行、串口调试等动作的时间与对应固件文件名。\n' +
     '4. 异常信息：应用崩溃时的堆栈文本，用于定位故障。\n' +
     '5. 你主动提交的内容：问题反馈的文字与联系方式。'],
    ['三、我们如何使用这些信息',
     '仅用于以下目的：统计有多少台设备在使用、判断哪些版本与机型出现问题、排查烧录失败与崩溃、改进应用体验。我们不会用这些信息做用户画像、广告推送或任何商业营销。'],
    ['四、权限说明',
     '1. USB 权限：连接开发板进行固件烧录、串口调试、读取设备状态，这是本应用的核心功能。\n' +
     '2. 存储（文件读写）：保存你导入或下载的固件 .bin 文件、导出日志。\n' +
     '3. 网络：获取固件目录、下载固件、上报统计与崩溃日志、检查更新。\n' +
     '除上述权限外，本应用不会申请通讯录、短信、通话记录、位置、相机、麦克风等权限。'],
    ['五、存储与保存期限',
     '统计与崩溃数据保存在我们自建的服务器上，保存期限不超过 180 天，到期后删除或匿名化处理。设备标识保存在你手机本地，卸载应用即被清除。固件文件与日志保存在你手机本地，由你自行管理。'],
    ['六、共享与第三方',
     '我们不会出售、出租或向任何第三方共享你的个人信息。应用内展示的固件目录来自 M5Stack 官方社区接口（burner.m5stack.com），访问时你的网络请求会经过该服务，适用其自身的隐私规则。除此之外不接入任何第三方统计、广告或推送 SDK。'],
    ['七、你的权利',
     '你可以在“我的 → API 缓存”清理本地缓存，在“我的 → 本机固件”删除本地固件；卸载应用可清除全部本地数据。如需删除服务器上的统计记录，可通过下方联系方式提出，我们会在 15 个工作日内处理。'],
    ['八、未成年人',
     '本应用面向具备开发板使用经验的用户，不面向 14 周岁以下儿童。若你是未成年人，请在监护人陪同下使用。'],
    ['九、政策更新',
     '本政策如有变更，会在应用内与本政策页面同步更新并标注更新日期。涉及收集范围扩大的变更，会再次征求你的同意。'],
    ['十、联系我们',
     '官方抖音号 Whitesmith，抖音 ID 46237530700。你也可以通过应用内“问题反馈”提交问题。']
  ];

  function privacyBodyHtml() {
    return PRIVACY_SECTIONS.map(function (s) {
      return '<div class="pp-sec"><div class="pp-t">' + esc(s[0]) + '</div>' +
        '<div class="pp-p">' + esc(s[1]).replace(/\n/g, '<br>') + '</div></div>';
    }).join('') +
      '<div class="pp-sec"><div class="pp-p pp-dim">更新日期：' + PRIVACY_UPDATED + '</div></div>';
  }

  function renderPrivacy(token) {
    view.innerHTML =
      subbar('隐私政策', '') +
      '<div class="pp-wrap"><div class="pp-lead">使用本应用前，请阅读以下说明。我们只收集维持功能所必需的最少信息。</div>' +
      privacyBodyHtml() + '</div>';
  }

  function privacyAccepted() {
    try { return localStorage.getItem('m5:privacy') === '1'; } catch (e) { return false; }
  }

  /* ---------------- 启动提醒：一个弹窗，公告 + 更新各占一行 ---------------- */
  var RMD = { data: null, shown: false };

  function noticeSig(t) {
    var h = 0, i, x = String(t || '');
    for (i = 0; i < x.length; i++) { h = (h * 31 + x.charCodeAt(i)) | 0; }
    return 'n' + h;
  }

  function checkReminders() {
    if (RMD.shown) return;
    callNative('get', SITE_INDEX).then(function (r) {
      var d = (r && r.data) || {};
      var notice = String(d.notice || '');
      var img = String(d.noticeImage || '');
      var app = d.app || {};
      var v = String(app.versionName || '');
      var hasUpd = !!(v && verNewer(v, APP_VER));
      var sig = noticeSig(notice + '|' + img);
      var hasNotice = !!(notice || img) && localStorage.getItem('m5:noticeSeen') !== sig;
      if (!hasUpd && !hasNotice) return;
      RMD.data = { notice: notice, img: img, sig: sig, app: app, hasUpd: hasUpd, hasNotice: hasNotice };
      showReminder();
    }).catch(function () { });
  }

  function showReminder() {
    var d = RMD.data;
    if (!d || RMD.shown || document.getElementById('rmdMask')) return;
    RMD.shown = true;
    var rows = '';
    if (d.hasNotice) {
      var head = (d.notice || '').split('\n')[0].replace(/[【】]/g, '').trim() || '有新公告';
      var sub = (d.notice || '').split('\n').slice(1).join(' ').trim().slice(0, 26);
      rows += '<div class="rmd-row" data-act="rmd-notice">' +
        '<div class="rmd-ico">告</div>' +
        '<div class="rmd-txt"><div class="rmd-t">公告</div>' +
        '<div class="rmd-s">' + esc(head.slice(0, 18)) + (sub ? ' · ' + esc(sub) : '') + '</div></div>' +
        '<div class="rmd-go">›</div></div>';
    }
    if (d.hasUpd) {
      var vn = (d.app && d.app.versionName) || '';
      rows += '<div class="rmd-row" data-act="rmd-update">' +
        '<div class="rmd-ico up">升</div>' +
        '<div class="rmd-txt"><div class="rmd-t">应用更新</div>' +
        '<div class="rmd-s">v' + esc(vn) + ' 可更新 · 当前 v' + esc(APP_VER) + '</div></div>' +
        '<div class="rmd-go">›</div></div>';
    }
    var mask = document.createElement('div');
    mask.className = 'pp-mask';
    mask.id = 'rmdMask';
    mask.innerHTML =
      '<div class="pp-card">' +
        '<div class="pp-card-t">提醒</div>' +
        '<div class="rmd-list">' + rows + '</div>' +
        '<div class="pp-actions">' +
          '<button class="pp-btn primary" data-act="rmd-close">知道了</button>' +
        '</div>' +
      '</div>';
    document.body.appendChild(mask);
  }

  function closeReminder(markRead) {
    var m = document.getElementById('rmdMask');
    if (m && m.parentNode) m.parentNode.removeChild(m);
    if (markRead && RMD.data && RMD.data.sig) {
      try { localStorage.setItem('m5:noticeSeen', RMD.data.sig); } catch (e) { }
    }
  }

  function renderNotice(token) {
    if (!RMD.data) {
      view.innerHTML = subbar('公告', '') + '<p class="set-note" style="padding:24px 20px">正在获取公告…</p>';
      callNative('get', SITE_INDEX).then(function (r) {
        var x = (r && r.data) || {};
        var nt = String(x.notice || ''), im = String(x.noticeImage || '');
        RMD.data = { notice: nt, img: im, sig: noticeSig(nt + '|' + im), app: x.app || {}, hasUpd: false, hasNotice: true };
        if (token === renderToken) render();
      }).catch(function () {
        view.innerHTML = subbar('公告', '') + '<p class="set-note" style="padding:24px 20px">连不上服务器，稍后再试</p>';
      });
      return;
    }
    if (RMD.data.sig) { try { localStorage.setItem('m5:noticeSeen', RMD.data.sig); } catch (e) { } }
    var d = RMD.data || {};
    var txt = d.notice || '暂无公告';
    var img = d.img || '';
    view.innerHTML = subbar('公告', '') +
      '<div style="padding:16px 20px 4px;white-space:pre-wrap;font-size:14.5px;line-height:1.8">' + esc(txt) + '</div>' +
      (img ? ('<div style="padding:12px 20px 0"><img src="' + esc(img) + '" style="width:100%;border-radius:16px;display:block;background:#fff" alt=""></div>' +
        '<div style="padding:8px 20px 0;font-size:12px;color:var(--text-3)">长按图片可保存到相册</div>') : '') +
      '<div style="padding:18px 20px 34px"><button class="pp-btn primary" style="width:100%;height:46px" data-act="rmd-back">返回</button></div>';
  }

  function showPrivacyGate() {
    var mask = document.createElement('div');
    mask.className = 'pp-mask';
    mask.id = 'ppMask';
    mask.innerHTML =
      '<div class="pp-card">' +
        '<div class="pp-card-t">隐私政策</div>' +
        '<div class="pp-card-p">为提供固件烧录与更新服务，本应用会收集设备型号、系统版本、IP 地址、随机生成的设备标识、烧录与崩溃记录，仅用于设备统计与故障排查，不用于广告，也不会向第三方共享。\n\n' +
          '点击“同意并继续”表示你已阅读并同意<a href="#" data-act="pp-open">《隐私政策》</a>。</div>' +
        '<div class="pp-actions">' +
          '<button class="pp-btn ghost" data-act="pp-deny">不同意</button>' +
          '<button class="pp-btn primary" data-act="pp-accept">同意并继续</button>' +
        '</div>' +
      '</div>';
    document.body.appendChild(mask);
  }

  function acceptPrivacy() {
    try { localStorage.setItem('m5:privacy', '1'); } catch (e) { }
    setTimeout(checkReminders, 500);
    try { if (Native.privacyAccept) Native.privacyAccept(); } catch (e) { }
    var m = document.getElementById('ppMask');
    if (m) m.parentNode.removeChild(m);
  }

  document.addEventListener('click', function (e) {
    var el = e.target.closest('[data-act]');
    if (!el) return;
    var act = el.getAttribute('data-act');
    if (act === 'pp-accept') { e.preventDefault(); acceptPrivacy(); return; }
    if (act === 'pp-open') {
      e.preventDefault();
      var m = document.getElementById('ppMask');
      if (!m) return;
      m.innerHTML =
        '<div class="pp-card full">' +
          '<div class="pp-card-t">隐私政策</div>' +
          '<div class="pp-scroll">' + privacyBodyHtml() + '</div>' +
          '<div class="pp-actions">' +
            '<button class="pp-btn ghost" data-act="pp-deny">不同意</button>' +
            '<button class="pp-btn primary" data-act="pp-accept">同意并继续</button>' +
          '</div>' +
        '</div>';
      return;
    }
    if (act === 'pp-deny') {
      e.preventDefault();
      try { Native.toast('需要同意隐私政策后才能使用本应用'); } catch (err) { }
      return;
    }

  }, true);

  render();

  if (!privacyAccepted()) showPrivacyGate();
  else setTimeout(checkReminders, 700);
})();
