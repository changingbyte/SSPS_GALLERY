# Vendored firebase_auth (permanent fix)

This is a vendored copy of `firebase_auth` 4.17.8 with the iOS/macOS non-modular header fix applied so builds succeed with current Xcode.

**Fix applied:** In all iOS and macOS `.h` files, `#import <Firebase/Firebase.h>` was replaced with:
```objc
@import FirebaseCore;
@import FirebaseAuth;
```

You can remove this override when you upgrade to firebase_auth 5.x/6.x (which use modular imports). Then delete this folder and the `dependency_overrides` entry for `firebase_auth` in the root `pubspec.yaml`.
