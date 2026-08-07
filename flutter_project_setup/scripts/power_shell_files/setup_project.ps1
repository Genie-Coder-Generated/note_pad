# Source all the helper scripts
. .\flutter_project_setup\scripts\power_shell_files\modules\setup_flutter_project\setup_flutter_project.ps1
. .\flutter_project_setup\scripts\power_shell_files\modules\setup_packages\setup_packages.ps1
. .\flutter_project_setup\scripts\power_shell_files\modules\upgrade_pub_dependencies\upgrade_flutter_pub_dependencies.ps1
. .\flutter_project_setup\scripts\power_shell_files\modules\setup_git_hub\setup_github.ps1
#. .\flutter_project_setup\scripts\power_shell_files\modules\setup_backend\setup_project_backend.ps1


# Main execution
# Step 1: Create the base Flutter project in the current directory
Setup-FlutterProject

# Step 2: Create packages in corresponding directories
Setup-Packages

# Step 3: Upgrade Flutter dependencies
Upgrade-FlutterPubDependencies

## Step 4: Setup DataBase & Auth
#Setup-ProjectBackend

# Optional: Final cleanup for the root project application layer
Write-Host "Running final code cleanup on root project..."
dart fix --apply


# Step 5: Initialize a Git repository
Setup-GitHubRepository


Write-Host "Flutter project $PROJECT_NAME with packages created and pushed to $gitUrl."


