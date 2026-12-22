<<<<<<< HEAD
# SpeakUp AI – Personal Android Edition

An offline-first, single-user Flutter app for gentle vocal exercises and English speaking practice.

## Important AI mode clarification

This build is configured for **LOCAL mode**. It does not send recordings to Gemini or any other cloud AI service. The included `GeminiCoach` is an optional adapter for a future online mode only. Gemini API is a cloud service; selecting Gemini as a provider cannot make Gemini run locally on an arbitrary Android phone.

The current offline coach uses deterministic rules and basic signal measurements. It is not a full AI speech-understanding model and does not provide phoneme-level pronunciation scoring.

## Features in this MVP

- Dashboard and daily voice routine
- Vocal exercises: breathing reset, humming, lip trills, articulation, gentle pitch glide
- English reading and speaking prompts
- WAV audio recording and playback
- Basic offline audio analysis: duration, RMS level, approximate pitch and zero-crossing indicator
- Local SQLite session history
- Optional Gemini adapter source (not active in local mode)
- No login, backend server, subscription or cloud storage

## Requirements

- Flutter stable (3.24+ recommended)
- Android Studio / Android SDK
- Android device or emulator with microphone support
- Java version compatible with the installed Flutter/Android Gradle Plugin toolchain

## Run

1. Install Flutter and Android Studio.
2. In this project directory, run:

   ```bash
   flutter doctor
   flutter create . --platforms=android
   ```

   If Flutter asks whether to overwrite existing platform files, preserve the supplied `android/app/src/main/AndroidManifest.xml` and Kotlin `MainActivity.kt`. The `flutter create` command generates the Gradle wrapper, root Gradle settings and remaining Android scaffold files. Keep the supplied app Gradle file, manifest, styles and Kotlin activity if prompted.

3. Fetch packages:

   ```bash
   flutter pub get
   ```

4. Check and run:

   ```bash
   flutter analyze
   flutter run
   ```

## Build APK

```bash
flutter clean
flutter pub get
flutter build apk --release
```

APK output:

`build/app/outputs/flutter-apk/app-release.apk`

Install on a connected device:

```bash
flutter install --release
```

## Gemini adapter (optional future online mode)

The current app does not call Gemini. If you later deliberately enable online AI, first add an explicit opt-in UI and privacy notice. For local development only, a key can be supplied as a build-time define:

```bash
flutter run --dart-define=GEMINI_API_KEY=YOUR_KEY
```

Do not distribute an APK containing a personal API key. A key embedded in an APK can be extracted. For a private app, prefer entering the key at runtime and storing it with Android Keystore-backed secure storage, or use a private proxy if you later accept online infrastructure.

The `GeminiCoach` adapter currently targets a Gemini text-generation endpoint. It is not used in LOCAL mode and is not a local model.

## Data and privacy

- Database: app-private SQLite database `speakup_personal.db`.
- Recordings: app-private `recordings/` directory.
- No account or server.
- The app's local-only setting defaults to enabled.
- Deleting all sessions removes saved recording files and database rows.

## Limitations

- The pitch estimate is a simple autocorrelation estimate from the first half-second of audio. It may be wrong for noisy, unvoiced or mixed speech.
- RMS and zero-crossing rate are signal measurements, not a voice-health, resonance, confidence or pronunciation score.
- This MVP does not yet implement speech-to-text, phoneme-level pronunciation scoring, real AI conversation or a true offline LLM.
- For reliable phoneme assessment, integrate a dedicated pronunciation engine later. Do not present an LLM transcript as a pronunciation score.

## Safety

Exercises are gentle practice only. Do not force a deeper voice, push volume, or continue through discomfort. Stop if you experience pain, persistent hoarseness, dizziness or strain. Seek an appropriately qualified voice professional for persistent voice concerns.


## Build APK and AAB online with Codemagic

This repository includes `codemagic.yaml` for a cloud build. Codemagic compiles the Flutter project on its build machines and exposes the APK and AAB as downloadable artifacts.

1. Create a GitHub repository and upload the contents of this `speakup_ai` folder to the repository root (do not upload the outer parent folder).
2. Create/sign in to Codemagic: https://codemagic.io/
3. In Codemagic, choose **Add application**, connect GitHub, authorize the Codemagic GitHub App for this repository, select the repository and choose Flutter.
4. Start the `speakup-android` workflow. The YAML workflow generates any missing Android platform scaffold, fetches packages, runs `flutter analyze`, then builds APK and AAB.
5. When the build finishes, open the build page's **Artifacts** section and download:
   - `.apk` for direct installation on your Android phone.
   - `.aab` for Google Play publishing/testing workflows.

The AAB is not directly installable by tapping it on a phone. Use the APK for direct installation. For Play Store distribution, configure Android release signing in Codemagic before publishing. Keep the signing key safe for future updates.

Codemagic builds the app in the cloud; it does not provide a live Android emulator that behaves like a phone in your browser. To test on a physical phone, download the APK and install it. You can also use Android Studio locally for emulator testing.

Cloud build services may have account, usage or billing limits; check the current plan before starting builds.
=======
# vocal-exersize
>>>>>>> 789221d9215b5679261502cd1348a3a5391752d9
