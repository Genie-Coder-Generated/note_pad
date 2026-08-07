. .\flutter_project_setup\scripts\power_shell_files\modules\upgrade_pub_dependencies\upgrade_and_build_all_flutter_packages.ps1

# Function to upgrade Flutter dependencies for all packages in the project
function Upgrade-FlutterPubDependencies {
    Write-Host "Auto-upgrading Flutter dependencies in all detected packages (parallel) under project: $GLOBAL:PROJECT_DIR"

    # Call Update-AndBuild-AllFlutterPackages with the basePath set to the project directory
    Update-AndBuild-AllFlutterPackages -basePath $GLOBAL:PROJECT_DIR
}