# Murafiq Glass — مرفق (Open Source)

**EN** — Murafiq Glass is an Android prayer-times / adhan app. The UI is a web app (HTML/JS) running inside a `WebView`, with a small native layer for alarms, the adhan service, the home-screen widget and the prayer-time app-lock.
This repository is the full, editable project: change anything, run one command, get an installable APK.

**AR** — تطبيق مواقيت صلاة وأذان للأندرويد. الواجهة مكتوبة بـ HTML/JS داخل `WebView`، وفيه طبقة native صغيرة للتنبيهات وخدمة الأذان والويدجت وقفل التطبيقات وقت الصلاة.
هذا المشروع كامل وقابل للتعديل: عدّل أي شيء، شغّل أمر واحد، يطلع لك APK جاهز للتثبيت.

- Package / الحزمة: `com.rafeeq.almuslim`
- Version / الإصدار: 2.3.0 (code 18) · minSdk 26 · targetSdk 34

## Build / البناء

Requirements / المتطلبات: **Java 11+** and an internet connection the first time (downloads Apktool and uber-apk-signer into `.tools/`).

```bash
./build.sh        # Linux / macOS / WSL
build.bat         # Windows
```

Output / الناتج: `dist/murafiq-glass.apk` (signed and zip-aligned, ready to install).

### Signing / التوقيع
- By default the APK is signed with a **debug key** — fine for testing and sideloading.
- For your own release key / لمفتاحك الخاص:
  ```bash
  mkdir keystore
  keytool -genkeypair -v -keystore keystore/release.jks -alias release \
          -keyalg RSA -keysize 2048 -validity 10000
  KS_PASS=yourpassword ./build.sh      # optional: KS_ALIAS, KEY_PASS
  ```
- ⚠️ Android only updates an installed app when the new APK is signed with the **same key**. A build signed with your key differs from the original release, so uninstall the old one first (app data is lost) or keep using your key from now on. Never commit `keystore/` (it is in `.gitignore`).

## Home-screen widget / الويدجت

- Layout: `app/res/layout/widget_prayer.xml` · glass background: `app/res/drawable/widget_glass.xml` · code: `java/com/rafeeq/almuslim/PrayerWidgetProvider.java`.
- Data flow: the web UI calls `AndroidBridge.call('widget', json)` -> `WidgetData.smali` stores it -> `PrayerWidgetProvider.build` draws the widget from the prayer times, streak and chosen color.
- الويدجت يعرض المواقيت الخمسة والأذان القادم والستريك. زر لتغيير اللون (تلقائي/أبيض/أسود/أزرق/غروب/أخضر) وزر للشفافية.
- Widget code: `java/com/rafeeq/almuslim/PrayerWidgetProvider.java`; its compiled smali is in `app/smali/` (recompile with javac + dx + apktool after editing).

## Project layout / هيكل المشروع

```
app/                       <- the whole app (Apktool project)
  assets/
    index.html             <- main UI / الواجهة الرئيسية
    bridge.js              <- JS <-> Android bridge glue
    asr/*.js               <- prayer logic: qibla, calendar, learning, alignment…
    audio/{adhan,fajr,ayat}/*.mp3   <- adhan sounds / أصوات الأذان (replace or add files)
  res/                     <- icons, widget layout (layout/widget_prayer.xml), widget info
  AndroidManifest.xml      <- permissions, services, receivers, widget
  smali*/com/rafeeq/almuslim/   <- native code (see below)
  apktool.yml              <- version name/code, SDK levels
build.sh / build.bat
```

### Native classes (smali) / الكلاسات الأصلية

| Class | Role |
|---|---|
| `MainActivity`, `Bridge` | WebView host and the `AndroidBridge` object the JS calls into |
| `Alarms`, `BootReceiver` | exact alarms for prayer times, rescheduling after reboot/update |
| `AdhanService`, `AdhanActivity`, `Adhan` | adhan playback, full-screen adhan screen, audio content provider |
| `PrayerWidgetProvider` | home-screen widget |
| `PrayerLockService`, `LockPerm`, `LockStore` | prayer-time app lock |
| `ImgSave`, `ModelPack` | helper classes (image saving, model pack) — names only, check the smali before relying on this |

## How to edit / كيف تعدّل

- **UI, text, logic, sounds** → edit files under `app/assets/` directly (plain HTML/JS/MP3), then run the build script. Most changes need nothing else.
- **Icons, widget layout, app name, colors** → `app/res/`.
- **Permissions, version, services** → `app/AndroidManifest.xml` and `app/apktool.yml` (`versionCode`, `versionName`).
- **Native behaviour** → the code is stored as **smali** (Android assembly) so it rebuilds byte-for-byte without changing the app's behaviour or look. To read it as Java, run [jadx](https://github.com/skylot/jadx) on the APK; to change it, edit the `.smali` files (or write the Java in Android Studio, compile, and convert with `d8`/`smali`).
- Do not rename the `smali*` folders or change `app/apktool.yml` keys unless you know why.

## Contributing / المساهمة
Fork, change, build, test on a device, open a pull request. Contributions of translations, adhan recordings (with clear licensing), and bug fixes are welcome.

## License
MIT — see `LICENSE`. The adhan/audio files in `app/assets/audio` belong to their respective reciters/owners: make sure you have the right to redistribute them before publishing, or replace them with files you own.


## Download / التنزيل

Latest APK (auto-built by GitHub Actions) / آخر نسخة تُبنى تلقائيًا:

```
https://github.com/abdo-q/murafiq-glass/releases/latest/download/murafiq-glass.apk
```

## What's new in 2.2 / الجديد

- Black/white themes redone as soft glass; Hijri calendar numbers fixed / الثيمان الأسود والأبيض زجاجيان وأرقام الهجري ظاهرة
- Profile on top with a single «الإعدادات» button / الملف الشخصي بالأعلى وزر واحد للإعدادات
- Azkar page drawn with the design-sheet shapes: wavy frames, scalloped counter seal, segmented ring, wavy progress, wave backgrounds (10 categories, search, favourites, share, reciter choice, offline download) / صفحة الأذكار الكاملة
- Notifications: salawat every 6 hours and virtuous days / إشعارات الصلاة على النبي والأيام الفاضلة
- **No synthesized sounds**: every sound is a real recording / لا أصوات مولّدة برمجيًا، كلها تسجيلات حقيقية

## Audio credits & licensing / مصادر الصوت

| Folder | Source | License |
|---|---|---|
| `assets/audio/azkar/ma*.mp3` | [thenasihun/me-azkar-web](https://github.com/thenasihun/me-azkar-web) | MIT |
| `assets/audio/azkar/0xx_*.mp3`, `1xx_*.mp3` (re-encoded to 56 kbps mono) | [roubix2026/athan_audio](https://github.com/roubix2026/athan_audio) | **no license stated** |
| `assets/audio/occ/*.mp3` | short clips cut from the recordings above and from `audio/adhan` | same as source |
| `assets/audio/adhan`, `fajr`, `ayat` | from the original project | not stated |

⚠️ Several recordings come from repositories that publish **no license**. Before you rely on this repository for anything beyond personal use, confirm redistribution rights with the original authors or replace those files. Quran verses are streamed from everyayah.com at runtime (not bundled).

Matching of recordings to texts was done from the file names; please listen to each one before a public release.
