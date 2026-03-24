#!/bin/sh
set -euo pipefail

echo "==> Xcode Cloud: post-clone setup"
echo "PWD: $(pwd)"

# Ensure Flutter-generated iOS config exists.
flutter --version
flutter pub get

# Install CocoaPods so Pods xcfilelists and support files exist.
cd ios
pod install --repo-update
cd ..

echo "==> Post-clone setup complete"
