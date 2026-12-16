# M5Burner App 源码（v6.69 / versionCode 320）· M5Burner App Source

中文 · English — 本文件先中文后英文。Both languages are in this file: Chinese first, then English.

> 说明：本仓库中的服务器地址已被替换为占位符 `your-server.example.com`，签名指纹与派生密钥也已省略，可自行替换为自己的服务器与签名配置。
> Note: server addresses in this repository have been replaced with the placeholder `your-server.example.com`, and the signing fingerprint / derived key are omitted. Replace them with your own server and signing setup.
>
> 本项目是基于 M5Stack M5Burner App（© M5Stack）的二次修改版本，仅供学习与研究；原 App 及其素材、接口的版权归 M5Stack 及各自权利人所有，请勿用于商业再分发。
> This project is a modified version of the M5Stack M5Burner App (© M5Stack), for study and research only. The original App, its assets and APIs remain the property of M5Stack and their respective owners; do not redistribute commercially.

---

## 中文

这是安卓 App「M5Burner」的源码（v6.69 / versionCode 320），用途是给手机接 Cardputer ADV（ESP32-S3）直接烧固件。
包名 `com.m5burner.app.parallel.unified`，minSdk 21，targetSdk 33。

### 架构一句话

原生壳（WebView + JS 桥）+ 纯前端单页。界面、路由、网络、烧录流程的编排都在前端；原生只负责 WebView 容器、串口/USB、解密前端资源、JS 桥、更新弹窗。

### 目录

| 路径 | 内容 |
|---|---|
| `web/app.js` | 前端全部逻辑，约 5600 行明文。页面渲染、路由、固件列表/详情、下载、烧录流程编排、设置、更新检查 |
| `web/index.html` | 页面壳 |
| `web/styles.css` | 全部样式 |
| `web/firmware-skill.js` | 固件识别规则（型号/版本从文件名或镜像里解析） |
| `emulator/` | 固件模拟器前端（Cardputer 屏幕与键盘绘制、固件镜像装载、meshtastic 启动流程），不含 wasm 内核和图片资源 |
| `native-smali/com/m5burner/app/` | 原生全部类，apktool 反编译产物，等价于 Java 源码 |
| `AndroidManifest.xml` | 清单 |
| `tools/enc.py` | 前端加密工具：`enc`/`dec`，构建时把 `app.js` 加密成 `assets/www/app.js.enc` |

### 原生类索引

- `MainActivity`：WebView 容器、启动流程、权限、`openInternal`（App 内打开网页，即 WebActivity）
- `MainActivity$3`：`shouldOverrideUrlLoading`，`file://` 放行，其余走 `openInternal`
- `Bridge`：JS 桥（接口名 `Native`）。方法按 `callNative(method,url)` 调，回调 `window.__nativeResolve(id, json)` / `window.__nativeReject(id, msg)`；`isAllowedApi` 白名单只放官方 api/v1 与本站域名
- `GuardAssets`：把 `assets/www/*.enc` 解密到 `filesDir/www`，戳记 `.stamp5` = `versionCode:signature`，版本号一变就重新解密，所以不存在旧缓存问题
- `ExtOpen`：外部浏览器跳转（主线程 Runnable，ACTION_VIEW → createChooser → 逐包显式启动 → 通知兜底）
- `Updater`：更新弹窗，`lambda$bind$3` 是原生侧现成的 UI 线程外跳实现
- `WebActivity`：App 内浏览器页
- `EspFlasher` / `UsbPortLink` / `UsbRawLink` / `UsbDevices`：USB 串口与 esptool 烧录
- `JitActivity` / `Jit2Activity`：固件模拟运行（ESP32-S3 JIT）
- `Telemetry`：设备与操作上报
- `Translator`、`PaperUi`、`NativeUi`、`SerialMonitor`、`ServerActivity`、`AboutActivity`、`FeedbackActivity`：其余页面与工具类

### 服务器地址配置

源码里需要填写自己服务器的地方（默认是占位符 `your-server.example.com`）：

- `web/app.js` 顶部：`SITE_INDEX`（index.json）、`SITE_HOME`、`SITE_DL`、`WB_RELAY`、`LAUNCHER_WIKI`、`UFW_BASE` 等
- `native-smali/m5burner/app/`：`Bridge.smali`、`ExtOpen.smali`、`FeedbackActivity$1.smali`、`ServerActivity.smali`、`Telemetry.smali`、`Telemetry$1.smali`、`Updater$2.smali`
- 服务器端接口（`/m5/...`、`/m5admin/...`）不在本仓库内

### 加密与签名

前端的 `app.js` 不以明文进包，而是加密成 `assets/www/app.js.enc`，运行时由 `GuardAssets` 解密到应用私有目录。密钥不是写死的，由**签名证书指纹**派生：

- 密钥派生：`key = SHA256(指纹 + "|m5guard-v1")[:16]`，`iv = SHA256(指纹 + "|m5guard-iv-v1")[:16]`
- 算法：AES-128-CBC + PKCS5
- 用法：`python tools/enc.py enc --sig <你的签名SHA256> --in web/app.js --out assets/www/app.js.enc`，`dec` 反过来
- 需要用自己的签名证书，把指纹填到 `GuardAssets` 与 `tools/enc.py` 对应的位置

### 构建方式

这套是 apktool 工程，不是 Gradle 工程。

1. 改前端：编辑 `web/app.js` → `python tools/enc.py enc --sig <签名SHA256> --in web/app.js --out assets/www/app.js.enc`
2. 打包：`apktool b <工程目录> -o unsigned.apk`
3. 签名：`apksigner` + 自己的 keystore
4. 原生改动走 smali，或用 javac + d8 + baksmali 生成 smali 片段再放进去

### 已知的几个坑

1. **JS 桥不在 UI 线程**。`Bridge` 的方法在 WebView 的 JavaBridge 线程执行，直接 `Toast` 会因为没有 Looper 抛异常，`startActivity` 也可能静默失败。一律 `runOnUiThread` 包一层。
2. **空网址判断容易写反**。smali 里 `.length()` 后是 `if-eqz` 才返回，写成 `if-nez` 就等于「有网址就返回」，表现为点击毫无反应。
3. **HyperOS / MIUI 限制链式启动**。`ACTION_VIEW` 拉起别的 App 可能被系统静默拦截，不报错。兜底顺序：直接打开 → 系统选择器 → 按包名逐个显式启动 → 发通知。
4. **前端加密和版本戳绑定签名**。换签名或改 versionCode 都会触发重新解密，改加密密钥要在 `GuardAssets` 里同步。
5. **更新下载走直链**。点更新拿 `index.json` 里的 `app.url`（APK 直链），用系统浏览器打开直接下载。

### 说明

原生部分只有 smali，没有原始 Java 工程。要重构为 Gradle 工程，需要自行套壳工程把 smali 类搬过去；`web/` 目录可以直接当静态资源抄。

---

## English

Source of the Android App "M5Burner" (v6.69 / versionCode 320) for flashing Cardputer ADV (ESP32-S3) firmware from a phone over USB.
Package `com.m5burner.app.parallel.unified`, minSdk 21, targetSdk 33.

### Architecture in one line

Native shell (WebView + JS bridge) + a single-page front-end. UI, routing, networking and flashing orchestration live in the front-end; native only provides the WebView container, USB serial, front-end decryption, the JS bridge and the update dialog.

### Layout

| Path | Content |
|---|---|
| `web/app.js` | All front-end logic, ~5600 lines of plain JS: rendering, routing, firmware list/detail, download, flashing flow, settings, update check |
| `web/index.html` | Page shell |
| `web/styles.css` | All styles |
| `web/firmware-skill.js` | Firmware identification rules (model/version parsed from file name or image) |
| `emulator/` | Emulator front-end (Cardputer screen/keyboard drawing, firmware image loading, Meshtastic boot flow); no wasm kernel or image assets |
| `native-smali/com/m5burner/app/` | All native classes, apktool output, equivalent to Java source |
| `AndroidManifest.xml` | Manifest |
| `tools/enc.py` | Front-end crypto helper: `enc`/`dec`, encrypts `app.js` into `assets/www/app.js.enc` at build time |

### Native class index

- `MainActivity`: WebView container, startup flow, permissions, `openInternal` (in-App web page = WebActivity)
- `MainActivity$3`: `shouldOverrideUrlLoading`; `file://` passes through, everything else goes to `openInternal`
- `Bridge`: JS bridge (interface name `Native`). Called via `callNative(method,url)`, callbacks `window.__nativeResolve(id, json)` / `window.__nativeReject(id, msg)`; the `isAllowedApi` allow-list only admits the official api/v1 and your own domain
- `GuardAssets`: decrypts `assets/www/*.enc` into `filesDir/www`, stamp `.stamp5` = `versionCode:signature`, so any version change re-decrypts
- `ExtOpen`: external browser jump (main-thread Runnable, ACTION_VIEW → createChooser → per-package explicit launch → notification fallback)
- `Updater`: update dialog, `lambda$bind$3` is the existing off-UI-thread jump helper
- `WebActivity`: in-App browser page
- `EspFlasher` / `UsbPortLink` / `UsbRawLink` / `UsbDevices`: USB serial and esptool flashing
- `JitActivity` / `Jit2Activity`: firmware simulation (ESP32-S3 JIT)
- `Telemetry`: device and action reporting
- `Translator`, `PaperUi`, `NativeUi`, `SerialMonitor`, `ServerActivity`, `AboutActivity`, `FeedbackActivity`: other pages and helpers

### Server configuration

Where you point the App to your own server (default placeholder `your-server.example.com`):

- Top of `web/app.js`: `SITE_INDEX` (`index.json`), `SITE_HOME`, `SITE_DL`, `WB_RELAY`, `LAUNCHER_WIKI`, `UFW_BASE`, etc.
- `native-smali/m5burner/app/`: `Bridge.smali`, `ExtOpen.smali`, `FeedbackActivity$1.smali`, `ServerActivity.smali`, `Telemetry.smali`, `Telemetry$1.smali`, `Updater$2.smali`
- The server side (`/m5/...`, `/m5admin/...`) is not part of this repository

### Crypto and signing

`app.js` is not shipped in plaintext; it is encrypted into `assets/www/app.js.enc` and decrypted at runtime by `GuardAssets`. The key is derived from the **signing certificate fingerprint**:

- Derivation: `key = SHA256(fingerprint + "|m5guard-v1")[:16]`, `iv = SHA256(fingerprint + "|m5guard-iv-v1")[:16]`
- Cipher: AES-128-CBC + PKCS5
- Usage: `python tools/enc.py enc --sig <your signing SHA256> --in web/app.js --out assets/www/app.js.enc`, `dec` for the reverse
- Use your own signing cert and put its fingerprint where `GuardAssets` and `tools/enc.py` expect it

### Build

This is an apktool project, not a Gradle project.

1. Edit `web/app.js` → `python tools/enc.py enc --sig <sha256> --in web/app.js --out assets/www/app.js.enc`
2. `apktool b <project dir> -o unsigned.apk`
3. Sign with `apksigner` and your own keystore
4. Native changes go through smali, or javac + d8 + baksmali to produce smali snippets

### Known pitfalls

1. **The JS bridge runs off the UI thread.** `Bridge` methods run on the WebView JavaBridge thread; a direct `Toast` throws (no Looper) and `startActivity` may silently fail. Always wrap in `runOnUiThread`.
2. **Empty-URL checks are easy to invert.** In smali, `.length()` followed by `if-eqz` returns; writing `if-nez` means "return when a URL exists", i.e. taps do nothing.
3. **HyperOS / MIUI blocks chained launches.** `ACTION_VIEW` to another App can be silently dropped. Fallback order: direct open → system chooser → explicit launch per package → notification.
4. **Front-end encryption is bound to the signature and version stamp.** Changing the signing key or versionCode triggers re-decryption; keep `GuardAssets` in sync with the crypto key.
5. **Update downloads use a direct link.** Tapping update takes `app.url` from `index.json` (APK direct link) and opens the system browser.

### Notes

The native part is smali only; there is no original Java project. To move to Gradle, wrap the smali classes in your own shell project; `web/` can be copied directly as static assets.