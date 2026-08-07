function Run-FlutterBuildRunner {
    param (
        [Parameter(Mandatory = $true)]
        [string]$PackagePath
    )

    if (-Not (Test-Path $PackagePath)) {
        Write-Error "❌ The path '$PackagePath' does not exist."
        return
    }

    Push-Location $PackagePath

    if (-Not (Test-Path "pubspec.yaml")) {
        Write-Error "❌ No pubspec.yaml found in '$PackagePath'. Not a valid Flutter package."
        Pop-Location
        return
    }


    Write-Host "⚙️ Running 'build_runner build --delete-conflicting-outputs'..."
    flutter pub run build_runner build --delete-conflicting-outputs

    Pop-Location

    Write-Host "✅ Build completed for package at '$PackagePath'"
}
