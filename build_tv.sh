#!/bin/bash
# Kazumi TV - Android TV Build Script
# Requires: Flutter SDK 3.41+, Android SDK, JDK 17+

set -e

echo "=== Kazumi TV Build Script ==="
echo ""

# Check Flutter
if ! command -v flutter &> /dev/null; then
    echo "ERROR: Flutter SDK not found. Install it from https://docs.flutter.dev/get-started/install"
    exit 1
fi

echo "Flutter version: $(flutter --version | head -1)"

# Set Android SDK
export ANDROID_HOME="${ANDROID_HOME:-$HOME/Android/Sdk}"
export ANDROID_SDK_ROOT="$ANDROID_HOME"

if [ ! -d "$ANDROID_HOME/platforms" ]; then
    echo "ERROR: Android SDK not found at $ANDROID_HOME"
    echo "Install Android SDK command-line tools: https://developer.android.com/studio#command-tools"
    exit 1
fi

echo "Android SDK: $ANDROID_HOME"

# Step 1: Get dependencies
echo ""
echo "[1/4] Installing dependencies..."
flutter pub get

# Step 2: Run build_runner for code generation
echo ""
echo "[2/4] Running code generation (build_runner)..."
flutter pub run build_runner build --delete-conflicting-outputs

# Step 3: Build APK
echo ""
echo "[3/4] Building APK for Android TV (arm64)..."
flutter build apk --target-platform android-arm64 --release

# Step 4: Output location
echo ""
echo "[4/4] Build complete!"
echo ""
echo "APK location: build/app/outputs/flutter-apk/app-arm64-v8a-release.apk"
echo ""
echo "To install on Android TV:"
echo "  1. Connect via ADB: adb connect <TV_IP>"
echo "  2. Install: adb install build/app/outputs/flutter-apk/app-arm64-v8a-release.apk"
echo ""
echo "To build for all architectures:"
echo "  flutter build apk --release"
