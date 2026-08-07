function Reset-TestFiles {
    param (
        [Parameter(Mandatory = $true)]
        [string]$packagePath
    )

    $packageName = Split-Path $packagePath -Leaf
    $testDir = Join-Path $packagePath "test"
    $testFile = Join-Path $testDir "${packageName}_test.dart"

    # Ensure test directory exists
    if (-not (Test-Path $testDir)) {
        Write-Host "Creating test directory: $testDir"
        New-Item -ItemType Directory -Path $testDir | Out-Null
    }

    # Create or reset the test file
    Write-Host "Resetting test file: $testFile"
    "void main() {}" | Set-Content -Path $testFile -Encoding UTF8

    Write-Host "Test file ready: $testFile"
}
