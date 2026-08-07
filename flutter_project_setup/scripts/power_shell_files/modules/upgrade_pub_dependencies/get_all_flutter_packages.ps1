
function Get-AllFlutterPackages
{
    param(
        [string]$basePath = "."
    )

    Write-Host "Scanning for Flutter packages under: $basePath"

    $pubspecFiles = Get-ChildItem -Path $basePath -Recurse -Filter "pubspec.yaml" -File

    # Exclude build and .dart_tool directories
    $filteredPubspecFiles = $pubspecFiles | Where-Object {
        $_.FullName -notmatch '\\build\\' -and $_.FullName -notmatch '\\.dart_tool\\'
    }

    return $filteredPubspecFiles
}
