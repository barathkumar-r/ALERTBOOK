@echo off
setlocal
set "FLUTTER=C:\Users\KPRCAS\Downloads\flutter_windows_3.50.4-stable\flutter\bin\flutter.bat"
if not exist "%FLUTTER%" set "FLUTTER=flutter"

if "%ANDROID_HOME%"=="" (
  if exist "%LOCALAPPDATA%\Android\Sdk" set "ANDROID_HOME=%LOCALAPPDATA%\Android\Sdk"
)

pushd "%~dp0..\Source-Code"
call "%FLUTTER%" pub get
if errorlevel 1 goto :err
call "%FLUTTER%" build apk --release
if errorlevel 1 goto :err
copy /Y "build\app\outputs\flutter-apk\app-release.apk" "%~dp0alterbook-1.0.0.apk"
if errorlevel 1 goto :err
popd
echo APK relocated to: %~dp0alterbook-1.0.0.apk
exit /b 0

:err
popd
exit /b 1
