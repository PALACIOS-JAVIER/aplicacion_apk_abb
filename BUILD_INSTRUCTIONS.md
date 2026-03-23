# TasksDashboard - Build Instructions

## Prerequisites

- Node.js >= 18
- Android SDK (API 35)
- Android NDK 25.1.8937393
- JDK 17 (Eclipse Adoptium or similar)
- Gradle 8.x

## Setup

### 1. Install Dependencies

```bash
npm install
cd TasksDashboard
npm install
```

### 2. Android Emulator Setup

Start the Android emulator:
```bash
emulator -avd <your_avd_name>
```

Or use Android Studio's AVD Manager.

### 3. Development Build

Run on emulator:
```bash
npm run android
```

Or from TasksDashboard directory:
```bash
npm run android
```

## Building APK/AAB

### Debug APK

```bash
cd TasksDashboard/android
./gradlew assembleDebug
```

Output: `app/build/outputs/apk/debug/app-debug.apk`

### Release APK

First, create a keystore file:
```bash
keytool -genkey -v -keystore my-release-key.keystore -keyalg RSA -keysize 2048 -validity 10000 -alias my-key-alias
```

Then build:
```bash
cd TasksDashboard/android
./gradlew assembleRelease \
  -Pstore_file=path/to/my-release-key.keystore \
  -Pstore_password=your_store_password \
  -Pkey_alias=my-key-alias \
  -Pkey_password=your_key_password
```

Output: `app/build/outputs/apk/release/app-release.apk`

### Release AAB (Android App Bundle)

```bash
cd TasksDashboard/android
./gradlew bundleRelease \
  -Pstore_file=path/to/my-release-key.keystore \
  -Pstore_password=your_store_password \
  -Pkey_alias=my-key-alias \
  -Pkey_password=your_key_password
```

Output: `app/build/outputs/bundle/release/app-release.aab`

## Troubleshooting

### Gradle Build Fails

Clear gradle cache:
```bash
cd TasksDashboard/android
./gradlew clean
```

### Metro Bundler Issues

Clear metro cache:
```bash
npm start -- --reset-cache
```

### Native Module Errors

Rebuild native modules:
```bash
cd TasksDashboard
npm run android -- --no-packager
```

## Environment Variables

For CI/CD pipelines, set these environment variables instead of command-line flags:

```bash
export STORE_FILE=path/to/keystore.jks
export STORE_PASSWORD=your_password
export KEY_ALIAS=your_alias
export KEY_PASSWORD=your_key_password
```

Then build:
```bash
./gradlew assembleRelease
```

## Security Notes

- Never commit keystore files to version control
- Never commit `java_path_real.txt` or similar system-specific files
- Use environment variables for sensitive build parameters
- Keep `local.properties` in `.gitignore`
