. .\flutter_project_setup\scripts\power_shell_files\modules\setup_flutter_project\read-project_details.ps1
. .\flutter_project_setup\scripts\power_shell_files\modules\setup_flutter_project\create_flutter_project.ps1
# setup_flutter_project.ps1

function Setup-FlutterProject {
    Write-Host "`n🚀 Starting Flutter project setup..." -ForegroundColor Cyan

    # Step 1: Read project details (sets $global:PROJECT_NAME, $global:ORG_NAME, etc.)
    Read-ProjectDetails

    # Step 2: Create the Flutter project based on gathered inputs
    Create-FlutterProject

    Write-Host "`n✅ Flutter project '$global:PROJECT_NAME' successfully created!" -ForegroundColor Green
}
