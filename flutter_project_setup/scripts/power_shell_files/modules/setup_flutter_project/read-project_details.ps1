. .\flutter_project_setup\scripts\power_shell_files\modules\setup_flutter_project\get_project_directory.ps1

# Function to prompt for project details
function Read-ProjectDetails {
    $details = Get-ProjectDirectory
    $GLOBAL:PROJECT_NAME = $details.Name
    $GLOBAL:PROJECT_DIR = $details.Dir

    Write-Host "PROJECT_NAME: $PROJECT_NAME Directory: $PROJECT_DIR"

    # Set a default organization
    $defaultOrganization = "com.example"

    # Prompt user, showing the default value
    Write-Host "Enter your organization (Press Enter to use '$defaultOrganization'):"
    $inputOrganization = Read-Host

    # Use the input if provided; otherwise, use the default
    $GLOBAL:ORGANIZATION = if ($inputOrganization) { $inputOrganization } else { $defaultOrganization }

    Write-Host "Using ORGANIZATION: $GLOBAL:ORGANIZATION"
}
