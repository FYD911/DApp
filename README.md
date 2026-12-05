# Dating to Marry

Native Flutter demo. Phase 1 covers the animated splash and the 36 onboarding
routes. The UI uses Plus Jakarta Sans bundled locally and Flutter widgets. Riverpod holds
session answers and go_router manages the navigation history.

## Run

Use Flutter 3.38.5. For Android builds, use JDK 17 and Android SDK platform 36.

```sh
flutter pub get
flutter analyze
flutter test
flutter run
```

The welcome flow accepts **481526** for OTP and **AVA-7K2Q** for the demo
invite. Credentials, device checks, passkey, selfie and social sign-in are
simulated. No user data goes to remote services. Sample portraits are bundled
locally from Pravatar. Plus Jakarta Sans is distributed under the included OFL.

Phase 1 ends at an onboarding completion screen. Discovery and other tabs
follow in their respective phases.

## Design review

Pull requests run Flutter analysis and tests, build a temporary web app, and
upload side-by-side design and Flutter images as the `screenshots` artifact.
Changes to individual onboarding files select those screens. Shared Flutter
changes capture all implemented onboarding routes and the splash. The comment
workflow reads the report from the completed run, including for fork PRs.

The HTML reference is in `design/`. Generated APKs and ZIPs are ignored.
