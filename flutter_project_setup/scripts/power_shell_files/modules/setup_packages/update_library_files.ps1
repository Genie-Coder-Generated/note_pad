function Update-LibraryFiles
{
    param ([string]$packagePath)

    $packageName = Split-Path -Leaf $packagePath
    $libDir = "$packagePath\lib"
    $backupFile = "$libDir\$packageName`_backup.dart"
    $libraryFile = "$libDir\$packageName.dart"

    if (Test-Path $backupFile)
    {
        Copy-Item -Path $backupFile -Destination $libraryFile -Force
        Write-Host "Updated $libraryFile using $backupFile"
    }
    else
    {
        Write-Host "Warning: No library backup file '$backupFile' found for $packagePath. Skipping update."
    }
}
