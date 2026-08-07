# create_flutter_project.ps1
. .\flutter_project_setup\scripts\power_shell_files\modules\setup_flutter_project\get_project_directory.ps1

# Function to create Flutter project inside the project directory
function Create-FlutterProject
{
    $details = Get-ProjectDirectory
    $projectDir = $details.Dir
    $projectName = $details.Name

    # Ensure the directory exists
    if (-Not (Test-Path $projectDir))
    {
        Write-Host "Error: The directory $projectDir does not exist. Creating it now..."
        New-Item -ItemType Directory -Path $projectDir | Out-Null
    }

    # Change directory **before** creating the project
    Set-Location -Path $projectDir

    # Create the Flutter project
    Write-Host "Creating Flutter project in: $projectDir"

    flutter create --project-name "$projectName" --org "$ORGANIZATION" "$projectDir"

    # Update main pubspec.yaml from backup file
    Update-PubspecYaml -packagePath $projectDir

    #    # Install dependencies
    #    Upgrade-FlutterDependencies
}
