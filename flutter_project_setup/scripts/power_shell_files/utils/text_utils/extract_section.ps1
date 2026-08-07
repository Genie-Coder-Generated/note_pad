

# Function to extract a section from the backup file
function Extract-Section {
    param(
        [string]$section,
        [string]$backupFile
    )

    # Ensure the backup file exists
    if (-Not (Test-Path $backupFile)) {
        Write-Host "Error: Backup file '$backupFile' not found."
        return $null
    }

    $flag = $false
    $output = @()

    # Read the file line by line
    Get-Content $backupFile | ForEach-Object {
        if ($_ -match "^$section") {
            $flag = $true
            return
        }
        if ($flag -and $_ -match "^[a-z_]+:") {
            $flag = $false
        }
        if ($flag) {
            $output += $_
        }
    }

    # Return extracted content
    if ($output.Count -eq 0) {
        Write-Host "Warning: Section '$section' not found in $backupFile."
        return $null
    }

    return $output -join "`n"
}