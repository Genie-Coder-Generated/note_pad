function Invoke-DartFix
{
    param (
        [Parameter(Mandatory=$true)]
        [string]$packagePath
    )

    if (Test-Path $packagePath)
    {
        Write-Host "Running dart fix for: $packagePath" -ForegroundColor Cyan
        Push-Location $packagePath
        try {
            # Melos or multi-package setups sometimes need pub get before fixing
            # dart pub get 
            dart fix --apply
        }
        catch {
            Write-Warning "Failed to execute dart fix in $packagePath"
        }
        finally {
            Pop-Location
        }
    }
    else
    {
        Write-Warning "Path not found: $packagePath. Skipping dart fix."
    }
}