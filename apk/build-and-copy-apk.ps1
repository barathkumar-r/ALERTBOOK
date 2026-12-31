$ErrorActionPreference = 'Stop'

$flutter = 'C:\Users\KPRCAS\Downloads\flutter_windows_3.50.4-stable\flutter\bin\flutter.bat'
if (-not (Test-Path $flutter)) {
  $flutter = 'flutter'
}

if (-not $env:ANDROID_HOME -and (Test-Path "$env:LOCALAPPDATA\Android\Sdk")) {
  $env:ANDROID_HOME = "$env:LOCALAPPDATA\Android\Sdk"
}

Push-Location "$PSScriptRoot\..\Source-Code"
try {
  & $flutter pub get
  & $flutter build apk --release
  Copy-Item ".\build\app\outputs\flutter-apk\app-release.apk" "$PSScriptRoot\alterbook-1.0.0.apk" -Force
  Write-Host "APK relocated to: $PSScriptRoot\alterbook-1.0.0.apk"
} finally {
  Pop-Location
}
