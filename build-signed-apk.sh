#!/bin/bash

# Make the script executable with: chmod +x build-signed-apk.sh

echo "Building signed APK..."

# Check if keystore exists
if [ ! -f "./keystore/release-key.jks" ]; then
    echo "Keystore file not found. Creating directory and generating keystore..."
    mkdir -p keystore
    
    echo "Follow the prompts to create your keystore:"
    keytool -genkey -v -keystore keystore/release-key.jks -keyalg RSA -keysize 2048 -validity 10000 -alias release
    
    if [ $? -ne 0 ]; then
        echo "Failed to create keystore. Exiting."
        exit 1
    fi
fi

# Clean and build the release APK
echo "Cleaning and building release APK..."
./gradlew clean assembleRelease

if [ $? -eq 0 ]; then
    echo "Build successful! The signed APK can be found in app/build/outputs/apk/release/"
else
    echo "Build failed. Please check the error messages above."
fi
