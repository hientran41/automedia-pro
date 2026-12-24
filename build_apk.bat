@echo off
echo === Building AutoMediaPro Universal APK ===
if exist gradlew.bat (
    call gradlew.bat assembleRelease assembleDebug
) else (
    gradle assembleRelease assembleDebug
)
echo Done! APK files generated in: app\build\outputs\apk\
pause
