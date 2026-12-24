#!/usr/bin/env bash
set -e
echo "=== Building AutoMediaPro Universal APK ==="
if [ -f "./gradlew" ]; then
    chmod +x ./gradlew
    ./gradlew assembleRelease assembleDebug
else
    gradle assembleRelease assembleDebug
fi
echo "Done! APK files generated in: app/build/outputs/apk/"
