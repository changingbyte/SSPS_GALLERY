# Vendored url_launcher_ios (permanent fix)

This is a vendored copy of `url_launcher_ios` 6.2.4 with the Swift @MainActor fix applied so iOS builds succeed with current Xcode/Swift.

**Fix applied:** `URLLauncherPlugin` and `Launcher` protocol are annotated with `@MainActor` to satisfy Swift concurrency.

You can remove this override when the official package on pub.dev ships a version that includes this fix (e.g. url_launcher_ios >= 6.3.0). Then delete this folder and the `dependency_overrides` entry for `url_launcher_ios` in the root `pubspec.yaml`.
