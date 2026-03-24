#!/bin/sh
set -euo pipefail

echo "==> Xcode Cloud: pre-xcodebuild validation"

# Defensive re-run in case caches were cleared.
flutter pub get
cd ios
pod install
cd ..

echo "==> Pre-xcodebuild validation complete"
