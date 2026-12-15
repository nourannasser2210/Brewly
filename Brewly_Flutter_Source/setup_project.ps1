$ErrorActionPreference = "Stop"

$ProjectName = "brewly"
$BundlePath = Split-Path -Parent $MyInvocation.MyCommand.Path
$ProjectPath = Join-Path (Get-Location) $ProjectName

Write-Host "Creating Flutter project: $ProjectName"
flutter create $ProjectName

Write-Host "Copying Brewly source files..."
$LibPath = Join-Path $ProjectPath "lib"
if (Test-Path $LibPath) {
    Remove-Item $LibPath -Recurse -Force
}
Copy-Item -Path (Join-Path $BundlePath "lib") -Destination $ProjectPath -Recurse -Force

Copy-Item -Path (Join-Path $BundlePath "pubspec.yaml") -Destination $ProjectPath -Force
Copy-Item -Path (Join-Path $BundlePath "README.md") -Destination $ProjectPath -Force
Copy-Item -Path (Join-Path $BundlePath ".gitignore") -Destination $ProjectPath -Force

$ScreenshotsPath = Join-Path $ProjectPath "screenshots"
if (Test-Path $ScreenshotsPath) {
    Remove-Item $ScreenshotsPath -Recurse -Force
}
Copy-Item -Path (Join-Path $BundlePath "screenshots") -Destination $ProjectPath -Recurse -Force

Push-Location $ProjectPath
flutter pub get
Pop-Location

Write-Host ""
Write-Host "Done. Open '$ProjectPath' in Android Studio and run lib/main.dart."
