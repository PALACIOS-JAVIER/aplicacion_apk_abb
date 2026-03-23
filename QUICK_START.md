# Quick Start Guide - TasksDashboard

## 1. Initial Setup (First Time Only)

```bash
# Install root dependencies
npm install

# Install TasksDashboard dependencies
cd TasksDashboard
npm install
cd ..
```

## 2. Start Development

### Option A: Using npm scripts from root
```bash
npm run android
```

### Option B: Using npm scripts from TasksDashboard
```bash
cd TasksDashboard
npm run android
```

### Option C: Manual gradle command
```bash
cd TasksDashboard/android
./gradlew installDebug
```

## 3. Run on Android Emulator

Make sure emulator is running:
```bash
emulator -avd <your_avd_name> &
```

Then run:
```bash
npm run android
```

## 4. Build Debug APK

```bash
cd TasksDashboard/android
./gradlew assembleDebug
```

Output: `app/build/outputs/apk/debug/app-debug.apk`

## 5. Build Release APK/AAB

### Step 1: Create Keystore (One time)
```bash
keytool -genkey -v -keystore my-release-key.keystore \
  -keyalg RSA -keysize 2048 -validity 10000 -alias my-key-alias
```

### Step 2: Set Environment Variables
```bash
# Linux/macOS
export STORE_FILE=./my-release-key.keystore
export STORE_PASSWORD=your_password
export KEY_ALIAS=my-key-alias
export KEY_PASSWORD=your_key_password

# Windows (PowerShell)
$env:STORE_FILE=".\my-release-key.keystore"
$env:STORE_PASSWORD="your_password"
$env:KEY_ALIAS="my-key-alias"
$env:KEY_PASSWORD="your_key_password"
```

### Step 3: Build
```bash
# Linux/macOS
./build-release.sh apk    # For APK
./build-release.sh aab    # For AAB

# Windows
build-release.bat apk     # For APK
build-release.bat aab     # For AAB
```

## 6. Common Issues

### Metro Bundler Error
```bash
npm start -- --reset-cache
```

### Gradle Build Error
```bash
cd TasksDashboard/android
./gradlew clean
./gradlew assembleDebug
```

### Native Module Error
```bash
cd TasksDashboard
npm run android -- --no-packager
```

### Port Already in Use
```bash
# Kill process on port 8081
lsof -ti:8081 | xargs kill -9  # Linux/macOS
netstat -ano | findstr :8081   # Windows (find PID)
taskkill /PID <PID> /F         # Windows (kill process)
```

## 7. Project Structure

```
Aplicacion_APK/
├── TasksDashboard/              # Main React Native app
│   ├── android/                 # Android native code
│   ├── ios/                     # iOS native code
│   ├── src/                     # TypeScript source
│   │   ├── screens/             # Screen components
│   │   ├── components/          # Reusable components
│   │   ├── hooks/               # Custom hooks
│   │   ├── store/               # Redux store
│   │   ├── data/                # Database & API
│   │   └── types/               # TypeScript types
│   ├── App.tsx                  # Root component
│   └── package.json
├── package.json                 # Root package.json
├── BUILD_INSTRUCTIONS.md        # Detailed build guide
├── FIXES_APPLIED.md            # Summary of fixes
└── build-release.sh/bat        # Build scripts
```

## 8. Features

✓ Task management with offline support
✓ WatermelonDB for local storage
✓ Redux for state management
✓ Camera and gallery integration
✓ Network status detection
✓ Sync with remote API
✓ Custom native avatar component

## 9. Testing

```bash
# Run tests
npm test

# Run linter
npm run lint

# Run on device
npm run android -- --deviceId <device_id>
```

## 10. Deployment

See `BUILD_INSTRUCTIONS.md` for detailed deployment procedures.

---

**Need help?** Check `BUILD_INSTRUCTIONS.md` or `FIXES_APPLIED.md`
