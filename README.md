# Campus Navigation App

A simple Flutter demo: search and pick campus places on **Home**, see them on a **Google Map**, read a short direction line, and use **text-to-speech** for directions. Data is a hardcoded list (no backend).

## Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) installed and on your `PATH`
- For a real device or emulator: Android Studio / Xcode as usual for Flutter
- A **Google Cloud** project with billing enabled (Google provides a free tier; see [Google Maps Platform pricing](https://developers.google.com/maps/billing-and-pricing/pricing))

## How to add your Google Maps API key

Maps only render tiles after you enable the right SDKs and paste valid keys.

### 1. Google Cloud Console

1. Open [Google Cloud Console](https://console.cloud.google.com/) and select or create a project.
2. Go to **APIs & Services → Library** and enable:
   - **Maps SDK for Android** (for Android builds)
   - **Maps SDK for iOS** (for iOS builds)
   - **Maps JavaScript API** (for **Flutter Web** — required or the map will error on web)
3. Go to **APIs & Services → Credentials → Create credentials → API key**.
4. Restrict the key (recommended):
   - **Android**: restrict by package name + SHA-1 of your debug/release keystore.
   - **iOS**: restrict by bundle ID (e.g. `com.example.campus.campusNavigationApp` — check `ios/Runner` in Xcode if you change it).

### 2. Android

Edit `android/app/src/main/AndroidManifest.xml` inside `<application>`:

```xml
<meta-data
    android:name="com.google.android.geo.API_KEY"
    android:value="YOUR_ANDROID_MAPS_API_KEY" />
```

Replace `YOUR_ANDROID_MAPS_API_KEY` with your key (the placeholder is there in this project).

### 3. iOS

Edit `ios/Runner/AppDelegate.swift` and replace `YOUR_IOS_MAPS_API_KEY`:

```swift
GMSServices.provideAPIKey("YOUR_IOS_MAPS_API_KEY")
```

You may use the same key as Android with **both** Maps SDK for Android and Maps SDK for iOS enabled, or create separate keys per platform.

From the `ios` folder, run `pod install` if CocoaPods asks for it when you build.

### 4. Web (`web/index.html`)

Flutter Web does **not** read the Android/iOS keys. Load the Maps JavaScript API in the page `<head>` (already present in this project):

```html
<script src="https://maps.googleapis.com/maps/api/js?key=YOUR_WEB_MAPS_API_KEY"></script>
```

Replace `YOUR_WEB_MAPS_API_KEY` with a key that has **Maps JavaScript API** enabled. For local dev, you can add an HTTP referrer restriction like `http://localhost:*` and `http://127.0.0.1:*`.

### Troubleshooting

- **Gray map / “This page can’t load Google Maps correctly”**: Use a real API key, enable the correct Maps API for that platform, and check billing is enabled on the Google Cloud project.
- **Web only**: Confirm the `<script>` line is in `web/index.html` and the key has **Maps JavaScript API** enabled.

## Steps to run the app

1. Open a terminal in the project folder (`campus_navigation_app`).
2. Install packages:

   ```bash
   flutter pub get
   ```

3. List devices:

   ```bash
   flutter devices
   ```

4. Run on a connected phone/emulator:

   ```bash
   flutter run
   ```

5. **Location**: On first launch, allow location when prompted so the map can show **My location** (blue dot). You can change fake campus coordinates in `lib/data/campus_locations.dart`.

## Project layout (short)

| Path | Purpose |
|------|--------|
| `lib/main.dart` | App theme, bottom navigation, AR FAB |
| `lib/data/campus_locations.dart` | Hardcoded list of places |
| `lib/screens/home_screen.dart` | Search + list |
| `lib/screens/map_screen.dart` | Map, markers, user location |
| `lib/screens/navigation_screen.dart` | Directions, voice (TTS), AR buttons |
| `docs/UI_SCREENS_FOR_PDF.md` | UI outline + screenshot placeholders for your PDF |

## Tests

```bash
flutter test
```


