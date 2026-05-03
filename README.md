# About Device / Contributors

A minimal Android application built with Flutter to display device information and contributor details for custom ROM environments.

This app serves as a lightweight companion where direct integration into system Settings is restricted or not feasible.

---

## Maintainer
Stanley Silas

## Developer
Stanley Silas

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

## Tech Stack

- Flutter
- Dart

---

## Installation

### Debug build
```bash
flutter build apk
adb install build/app/outputs/flutter-apk/app-release.apk