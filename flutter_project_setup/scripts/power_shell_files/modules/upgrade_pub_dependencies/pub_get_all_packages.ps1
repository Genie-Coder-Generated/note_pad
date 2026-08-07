
param(
[string]$basePath = "."
)

. .\flutter_project_setup\scripts\power_shell_files\modules\upgrade_pub_dependencies\upgrade_and_build_all_flutter_packages.ps1
 Write-Host "Upgrading all Flutter packages under: $basePath"

# Call Update-AndBuild-AllFlutterPackages with the basePath set to the project directory
Update-AndBuild-AllFlutterPackages -basePath $basePath 
   