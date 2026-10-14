# Update to target Android 16 (API 36)

This plan outlines the steps to update the Android project to target API level 36, as required by Google Play policies.

## User Review Required

> [!IMPORTANT]
> The update involves upgrading the Android Gradle Plugin (AGP) and Kotlin versions. This might require a newer version of Android Studio (Meerkat | 2024.3.1 or higher) and potentially Java 17+ for the build process.

## Proposed Changes

### Android Configuration

#### [MODIFY] [app/build.gradle.kts](file:///E:/Aayush/flutter/MMG_tms-git/android/app/build.gradle.kts)
- Update `compileSdk` to 36.
- Update `targetSdk` to 36.
- Update `jvmTarget` and `sourceCompatibility`/`targetCompatibility` to Java 17 (recommended for newer AGP versions).

#### [MODIFY] [settings.gradle.kts](file:///E:/Aayush/flutter/MMG_tms-git/android/settings.gradle.kts)
- Update Android Gradle Plugin (AGP) version to `9.3.1` (latest stable).
- Update Kotlin version to `2.4.10` (latest stable).

#### [MODIFY] [gradle-wrapper.properties](file:///E:/Aayush/flutter/MMG_tms-git/android/gradle/wrapper/gradle-wrapper.properties)
- Update Gradle distribution URL to version `8.12` to support the new AGP version.

## Verification Plan

### Automated Tests
- Run `gradlew clean assembleDebug` to ensure the project builds correctly with the new SDK and plugin versions.
- Run `flutter build apk` (if possible) to verify the Flutter integration.

### Manual Verification
- Verify the `targetSdkVersion` in the generated APK using `aapt` or by inspecting the build output.
- Check for any runtime issues on an Android 16 emulator (if available).
