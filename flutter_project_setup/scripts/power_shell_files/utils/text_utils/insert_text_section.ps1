. .\flutter_project_setup\scripts\power_shell_files\utils\text_utils\extract_section.ps1

function Insert-TextSection {
    param($section, $target, $backupFile)

    $tempSectionFile = New-TemporaryFile
    Extract-Section -section $section -backupFile $backupFile > $tempSectionFile

    Write-Host "Extracted $section section from $backupFile :"
    Get-Content $tempSectionFile
    Write-Host "-----------------------------------"

    $tempFile = "$target.tmp"

    # Ensure temp file exists before writing
    if (-not (Test-Path $tempFile)) {
        New-Item -Path $tempFile -ItemType File -Force | Out-Null
    }

    $count = 0
    $insertSpaceBeforeDevDeps = $false

    # Process the target file and insert the section
    Get-Content $target | ForEach-Object {
        # Check if we have reached the start of the section, e.g., dependencies: or dev_dependencies:
        if ($_ -match "^\w+:") {
            # If we are at the dev_dependencies section, set flag to insert space before it
            if ($_ -match "dev_dependencies:") {
                $insertSpaceBeforeDevDeps = $true
            }

            # Insert space only before dev_dependencies:
            if ($insertSpaceBeforeDevDeps) {
                Add-Content -Path $tempFile -Value ""
                $insertSpaceBeforeDevDeps = $false
            }
        }

        # Add current line to the temp file
        Add-Content -Path $tempFile -Value $_

        # When we reach the section we're interested in, insert the content
        if ($_ -match "^$section") {
            $count = 4
        }

        if ($count -gt 0) {
            $count--
            if ($count -eq 0) {
                Get-Content $tempSectionFile | ForEach-Object { Add-Content -Path $tempFile -Value $_ }
            }
        }
    }

    # Ensure $tempFile exists before moving it
    if (Test-Path $tempFile) {
        Move-Item -Path $tempFile -Destination $target -Force
    } else {
        Write-Host "Error: $tempFile was not created. Skipping Move-Item."
    }

    Remove-Item -Path $tempSectionFile
}