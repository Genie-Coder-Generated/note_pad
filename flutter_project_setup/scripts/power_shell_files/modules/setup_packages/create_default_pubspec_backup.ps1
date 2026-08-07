# Function to generate the default pubspec backup file with predefined contents
function Create-DefaultPubspecBackup
{
    param(
        [Parameter(Mandatory=$true)]
        [string]$BackupPath
    )

    # Define the path to the template file (assumed to be in the same directory as the script)
    $TemplatePath = Join-Path $PSScriptRoot "default_pubspec_backup.yaml"

    if (-not (Test-Path $TemplatePath)) {
        Write-Error "Template file not found at: $TemplatePath"
        return
    }

    Write-Host "Generating default backup file at '$BackupPath'..."

    # Load the content from the separate file as a raw string (-Raw preserves newlines)
    $defaultContent = Get-Content -Path $TemplatePath -Raw

    # Output content as UTF8 to preserve formatting safely
    Set-Content -Path $BackupPath -Value $defaultContent -Encoding UTF8
}