. .\flutter_project_setup\scripts\power_shell_files\utils\text_utils\insert_text_section.ps1
. .\flutter_project_setup\scripts\power_shell_files\modules\setup_packages\create_default_pubspec_backup.ps1


# Function to update pubspec.yaml dynamically with proper backup handling
function Update-PubspecYaml
{
    param($packagePath)

    $packagePubspec = "$packagePath/pubspec.yaml"
    $backupFile = "$packagePath/pubspec_backup.yaml"

    if (-not (Test-Path $packagePubspec))
    {
        Write-Host "Error: No pubspec.yaml found in '$packagePath'. Skipping update."
        return
    }

    if (-not (Test-Path $backupFile))
    {
        Write-Host "Warning: No backup file '$backupFile' found for $packagePath"
        Create-DefaultPubspecBackup -BackupPath $backupFile
    }

    Write-Host "Updating pubspec.yaml in '$packagePath' using backup '$backupFile'."

    $sections = @("dependencies:", "dev_dependencies:", "flutter:")
    foreach ($section in $sections)
    {
        Insert-TextSection -section $section -target $packagePubspec -backupFile $backupFile
    }

    Write-Host "Pubspec.yaml updated successfully."
}

