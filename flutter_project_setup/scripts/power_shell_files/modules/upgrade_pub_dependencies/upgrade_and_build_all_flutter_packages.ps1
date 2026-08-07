. .\flutter_project_setup\scripts\power_shell_files\modules\upgrade_pub_dependencies\get_all_flutter_packages.ps1
. .\flutter_project_setup\scripts\power_shell_files\modules\upgrade_pub_dependencies\run_flutter_Pub_get_and_upgrade.ps1
. .\flutter_project_setup\scripts\power_shell_files\modules\build_runner_util\build_runner_util.ps1


function Update-AndBuild-AllFlutterPackages
{
    param(
        [string]$basePath = "."
    )

    Write-Host "🚀 Auto-upgrading Flutter dependencies and running build_runner in all packages under: $basePath"

    # Get all pubspec.yaml files under the base path
    $pubspecFiles = Get-AllFlutterPackages -basePath $basePath

    foreach ($pubspec in $pubspecFiles)
    {
        $packageDirectory = Split-Path $pubspec.FullName -Parent

        Run-FlutterPubGetAndUpgrade -packagePath $packageDirectory -maxParallel 5
        Run-FlutterBuildRunner -packagePath $packageDirectory
    }

    Write-Host "`n✅ All packages updated and build_runner executed successfully."
}
