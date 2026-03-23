#!/bin/bash

# Build Release APK/AAB Script
# Usage: ./build-release.sh [apk|aab]

set -e

BUILD_TYPE=${1:-apk}

if [ "$BUILD_TYPE" != "apk" ] && [ "$BUILD_TYPE" != "aab" ]; then
    echo "Usage: ./build-release.sh [apk|aab]"
    exit 1
fi

# Check for required environment variables
if [ -z "$STORE_FILE" ] || [ -z "$STORE_PASSWORD" ] || [ -z "$KEY_ALIAS" ] || [ -z "$KEY_PASSWORD" ]; then
    echo "Error: Missing required environment variables:"
    echo "  STORE_FILE - Path to keystore file"
    echo "  STORE_PASSWORD - Keystore password"
    echo "  KEY_ALIAS - Key alias"
    echo "  KEY_PASSWORD - Key password"
    exit 1
fi

# Check if keystore file exists
if [ ! -f "$STORE_FILE" ]; then
    echo "Error: Keystore file not found: $STORE_FILE"
    exit 1
fi

cd TasksDashboard/android

echo "Building $BUILD_TYPE..."

if [ "$BUILD_TYPE" = "apk" ]; then
    ./gradlew assembleRelease \
        -Pstore_file="$STORE_FILE" \
        -Pstore_password="$STORE_PASSWORD" \
        -Pkey_alias="$KEY_ALIAS" \
        -Pkey_password="$KEY_PASSWORD"
    
    echo "✓ Release APK built successfully!"
    echo "Output: app/build/outputs/apk/release/app-release.apk"
else
    ./gradlew bundleRelease \
        -Pstore_file="$STORE_FILE" \
        -Pstore_password="$STORE_PASSWORD" \
        -Pkey_alias="$KEY_ALIAS" \
        -Pkey_password="$KEY_PASSWORD"
    
    echo "✓ Release AAB built successfully!"
    echo "Output: app/build/outputs/bundle/release/app-release.aab"
fi
