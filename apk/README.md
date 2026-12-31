# apk/

Release APKs are copied here after a build.

Run the helper script from `c:\greatest\apk`:

```powershell
.\build-and-copy-apk.ps1
```

Or run manually:

```powershell
cd ..\Source-Code
flutter build apk --release
Copy-Item ..\Source-Code\build\app\outputs\flutter-apk\app-release.apk ..\apk\alterbook-1.0.0.apk
```

Install on a connected phone with `adb install -r alterbook-1.0.0.apk`, or with `flutter install` from `Source-Code/`.
