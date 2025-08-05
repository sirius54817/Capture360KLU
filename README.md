```markdown
# Capture360KLU

Capture360KLU is an Android application project. This repository contains the Android Studio / Gradle project source, build configuration and a keystore for creating signed releases.

## Quick overview

- Project: Android app (Gradle + Android Studio)
- Module: `app/`
- Keystore: `keystore/release-key.jks` (do not share secret passwords)

## Requirements

- Java JDK 11+ (or the version required by the project's Gradle settings)
- Android SDK (platforms and build-tools matching the project's compileSdkVersion)
- Gradle (wrapper provided: `./gradlew`)

## Build (local)

1. Open the project in Android Studio, or from the command line:

```bash
./gradlew clean assembleDebug
```

2. For a signed release build, configure signing in `app/build.gradle` or provide properties in `gradle.properties` / `local.properties` and run:

```bash
./gradlew assembleRelease
```

Note: The keystore is present under `keystore/release-key.jks`. Keep passwords and key aliases out of version control.

## Running on a device/emulator

1. Install the debug APK from `app/build/outputs/apk/debug/` or use:

```bash
./gradlew installDebug
```

## Contributing

If you plan to contribute, please open issues or pull requests. Ensure sensitive data (passwords, API keys) are not committed.

## License & Contact

See `LICENSE` if present. For questions contact the repository owner.

```
# Capture360KLU
# Capture360KLU
# Capture360KLU
