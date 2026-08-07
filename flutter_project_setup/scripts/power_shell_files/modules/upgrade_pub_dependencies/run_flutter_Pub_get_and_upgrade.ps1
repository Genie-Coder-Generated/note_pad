

function Run-FlutterPubGetAndUpgrade
{
    param (
        [string]$packagePath
    )

    $upgradeLog = "upgrade_log.txt"
    $packageName = Split-Path -Leaf $packagePath
    $startTime = Get-Date

    try
    {
        Push-Location $packagePath

        Write-Host "`n🚀 Upgrading package: $packageName" -ForegroundColor Cyan

        Write-Host "🔄 Running 'flutter pub get'..." -ForegroundColor Gray
        flutter pub get

        Write-Host "🔼 Running 'flutter pub upgrade'..." -ForegroundColor Gray
        flutter pub upgrade

        $endTime = Get-Date
        $elapsed = $endTime - $startTime

        Write-Host "✅ Successfully upgraded $packageName in $( $elapsed.TotalSeconds ) seconds." -ForegroundColor Green
        Add-Content -Path $upgradeLog -Value "$( Get-Date -Format "u" ) ✅ $packagePath upgraded in $( $elapsed.TotalSeconds ) seconds"
    }
    catch
    {
        Write-Host "❌ Upgrade failed for $packageName : $_" -ForegroundColor Red
        Add-Content -Path $upgradeLog -Value "$( Get-Date -Format "u" ) ❌ $packagePath failed: $_"
    }
    finally
    {
        Pop-Location
    }
}