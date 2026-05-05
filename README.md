# About Device / Contributors

A minimal Android application built with Flutter to display device information and contributor details for custom ROM environments.

This app serves as a lightweight companion where direct integration into system Settings is restricted or not feasible.

---

## Maintainer
[Stanly Silas](https://github.com/stanlysilas)

## Developer
[Stanly Silas](https://github.com/stanlysilas)

---

## Requirements

- Android 12 (API 31) or higher
- Not compatible with Android 11 and below

---

## Features

- Clean and minimal UI
- Displays contributor information
- Shows device details (model, Android version, build info)
- Lightweight and fast
- Designed for custom ROM usage

---

## Purpose

Modern Android security restrictions limit direct modification of the Settings app in prebuilt GSIs and user builds.  
This application provides a simple and reliable alternative to showcase contributor and device information without requiring system-level changes.

---

## Screenshots

<p align="left">
  <img src="assets/screenshots/team.png" width="30%" />
  <img src="assets/screenshots/rom.png" width="30%" />
  <img src="assets/screenshots/links.png" width="30%" />
  <img src="assets/screenshots/error.png" width="30%">
</p>

---

## Tech Stack

- Flutter
- Dart

---

## Installation

### Debug build
```bash
flutter build apk
adb install build/app/outputs/flutter-apk/app-release.apk
```

---

## ROM Integration (Production Use)

This app is designed to be bundled as a **system app**.

---

### Step - 1: Place the Config File

Create your `about_config.json` and place it in one of the following:

| Priority | Path                             |
| -------- | -------------------------------- |
| 1        | `/data/system/about_config.json` |
| 2        | `/vendor/etc/about_config.json`  |
| 3        | `/system/etc/about_config.json`  |

---

### Step - 2: Add to Device Tree (AOSP / ROM build)
```makefile
PRODUCT_COPY_FILES += \
    device/<vendor>/<device>/about_config.json:$(TARGET_COPY_OUT_SYSTEM)/etc/about_config.json
```

---

### Step - 3: Include the App

Add APK as a system app
```makefile
PRODUCT_PACKAGES += AboutApp
```

---

### Step - 4: Build & Flash

Once flashed:

- App auto-loads config
- No setup required

---

## Config File Specification

### Root Structure

```json
{
  "version": 1,
  "people": [],
  "overrides": {}
}
```

---
### Supported Keys
`people[]`
| Key            | Type    | Required | Description                                        |
| -------------- | ------- | -------- | -------------------------------------------------- |
| id             | string  | ✅        | Unique identifier (must not duplicate reserved ID) |
| name           | string  | ✅        | Display name                                       |
| designation    | string  | ✅        | Role/title                                         |
| photo          | string  | ❌        | Image path or URL                                  |
| isPhotoNetwork | boolean | ❌        | True if photo is a URL                             |
| links          | array   | ❌        | List of external links                             |

---

`links[]`
| Key  | Type   | Required | Description                    |
| ---- | ------ | -------- | ------------------------------ |
| type | string | ✅        | e.g. github, telegram, website |
| url  | string | ✅        | Full link                      |

---

`overrides{}`
| Key  | Type   | Required | Description                    |
| ---- | ------ | -------- | ------------------------------ |
| romName | string | ❌        | Name of your ROM e.g. Pixel Experience |
| romLogo  | string | ❌        | Image path o URL                      |

### Example Config

```json
{
  "version": 1,
  "people": [
    {
      "id": "maintainer_1",
      "name": "John Doe",
      "designation": "Maintainer",
      "photo": "https://example.com/photo.png",
      "isPhotoNetwork": true,
      "links": [
        {
          "type": "github",
          "url": "https://github.com/johndoe"
        }
      ]
    }
  ],
  "overrides": {
    "romName": "Pixel Experience",
    "romLogo": "/system/etc/rom_logo.png"
  }
}
```

---

## Important Rules

### Reserved ID Protection
- `core_author` is reserved
- Cannot be used in JSON
- App will reject config if used

---

### Validation Behavior
- Duplicate IDs -> rejected
- Invalid schema -> ignored
- App falls back safely

---

### ROM Name Resolution Priority
```
Overrides (JSON)
   ↓
System Properties
   ↓
Heuristic Detection
   ↓
Build ID (fallback)
```

---

### Development Mode
For testing without rebuilding ROM:
```bash
adb push about_config.json /storage/emulated/0/Android/data/org.rom.about/files/about_config.json
```
The app automatically checks this location in debug builds.

---

## Project Structure
```bash
lib/
├── core/
├── data/
├── features/
├── theme/
└── main.dart
```

---

## Design Principles
- Zero dependency on root
- Works across all ROM types
- Fail-safe data handling
- Minimal footprint
- Modular architecture

---

## Roadmap (Optional Future Work)
- OTA update checker
- ROM compatibility validator
- Theming support
- Settings integration (if allowed)

---

## Licence
MIT Licence

---

## Final Note
This app is intentionally simple—but the architecture is built for long-term extensibility across ROM ecosystems.