@echo off
REM Build Release APK/AAB Script for Windows
REM Usage: build-release.bat [apk|aab]

setlocal enabledelayedexpansion

set BUILD_TYPE=%1
if "%BUILD_TYPE%"=="" set BUILD_TYPE=apk

if not "%BUILD_TYPE%"=="apk" if not "%BUILD_TYPE%"=="aab" (
    echo Usage: build-release.bat [apk^|aab]
    exit /b 1
)

REM Check for required environment variables
if "!STORE_FILE!"=="" (
    echo Error: Missing STORE_FILE environment variable
    exit /b 1
)
if "!STORE_PASSWORD!"=="" (
    echo Error: Missing STORE_PASSWORD environment variable
    exit /b 1
)
if "!KEY_ALIAS!"=="" (
    echo Error: Missing KEY_ALIAS environment variable
    exit /b 1
)
if "!KEY_PASSWORD!"=="" (
    echo Error: Missing KEY_PASSWORD environment variable
    exit /b 1
)

REM Check if keystore file exists
if not exist "!STORE_FILE!" (
    echo Error: Keystore file not found: !STORE_FILE!
    exit /b 1
)

cd TasksDashboard\android

echo Building %BUILD_TYPE%...

if "%BUILD_TYPE%"=="apk" (
    call gradlew.bat assembleRelease ^
        -Pstore_file="!STORE_FILE!" ^
        -Pstore_password="!STORE_PASSWORD!" ^
        -Pkey_alias="!KEY_ALIAS!" ^
        -Pkey_password="!KEY_PASSWORD!"
    
    if !errorlevel! equ 0 (
        echo.
        echo ✓ Release APK built successfully!
        echo Output: app\build\outputs\apk\release\app-release.apk
    ) else (
        echo Build failed with error code !errorlevel!
        exit /b !errorlevel!
    )
) else (
    call gradlew.bat bundleRelease ^
        -Pstore_file="!STORE_FILE!" ^
        -Pstore_password="!STORE_PASSWORD!" ^
        -Pkey_alias="!KEY_ALIAS!" ^
        -Pkey_password="!KEY_PASSWORD!"
    
    if !errorlevel! equ 0 (
        echo.
        echo ✓ Release AAB built successfully!
        echo Output: app\build\outputs\bundle\release\app-release.aab
    ) else (
        echo Build failed with error code !errorlevel!
        exit /b !errorlevel!
    )
)

endlocal
