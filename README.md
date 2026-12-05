# Dating to Marry

An Android Flutter demo that bundles the supplied animated design in a local WebView. It opens at the animated splash and includes the 385 exported views and the screen index. **Explore demo** opens discovery directly. The screen code in the top bar opens the index.

## Run on Android

Use Flutter 3.38.5, JDK 17, and an Android SDK with platform 36 and the build tools required by Flutter. From this directory:

```sh
flutter pub get
flutter run
```

To produce a phone-installable debug APK:

```sh
flutter build apk --debug
```

Flutter writes the APK to `build/app/outputs/flutter-apk/app-debug.apk`.

## Demo behavior

- Sign-up accepts the demo code `481526`.
- Chat accepts a message and returns a scripted reply. Messages last for the current demo session.
- The original route links, search, choices, theme swatches, and toggles are available locally. Admin links that were missing from the export show an unavailable notice.
- Authentication, identity checks, calling, payments, and other service-driven screens illustrate mock states. They do not use device permissions or external services.

The visual source and interaction code live in `assets/ui`. Later API integrations can replace the scripted actions and demo replies in `demo.js`.

To inspect the UI on a development machine without Flutter, run `python3 -m http.server 8765 --bind 127.0.0.1 --directory assets/ui` and open `http://127.0.0.1:8765/`.
