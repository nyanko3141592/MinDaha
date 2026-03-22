#!/bin/bash
set -euo pipefail

APP_NAME="MinDaha"
BUILD_DIR=".build/release"
APP_BUNDLE="$BUILD_DIR/$APP_NAME.app"
CONTENTS="$APP_BUNDLE/Contents"
MACOS="$CONTENTS/MacOS"
RESOURCES="$CONTENTS/Resources"

# Build in release mode
swift build -c release

# Create .app bundle structure
rm -rf "$APP_BUNDLE"
mkdir -p "$MACOS" "$RESOURCES"

# Copy binary
cp "$BUILD_DIR/$APP_NAME" "$MACOS/$APP_NAME"

# Copy Info.plist
cp "$APP_NAME/Info.plist" "$CONTENTS/Info.plist"

# Copy app icon
if [ -f "$APP_NAME/Resources/AppIcon.icns" ]; then
    cp "$APP_NAME/Resources/AppIcon.icns" "$RESOURCES/AppIcon.icns"
fi

# Sign with ad-hoc signature
codesign --force --sign - "$APP_BUNDLE"

echo ""
echo "Built: $APP_BUNDLE"
echo ""
echo "To install:"
echo "  cp -r $APP_BUNDLE /Applications/"
echo ""
echo "To run:"
echo "  open $APP_BUNDLE"
