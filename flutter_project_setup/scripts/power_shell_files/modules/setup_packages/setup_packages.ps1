# setup_packages.ps1

. .\flutter_project_setup\scripts\power_shell_files\modules\setup_packages\create_flutter_package.ps1
. .\flutter_project_setup\scripts\power_shell_files\modules\setup_packages\update_library_files.ps1
. .\flutter_project_setup\scripts\power_shell_files\modules\setup_packages\update_pubspec_yaml.ps1
. .\flutter_project_setup\scripts\power_shell_files\modules\setup_packages\reset_test_files.ps1
. .\flutter_project_setup\scripts\power_shell_files\modules\setup_packages\invoke_dart_fix.ps1


# Function to setup packages
function Setup-Packages
{
    # Define directories to search for packages
    $directories = @("src/features", "src/commons", "src/config", "src/shared", "src/utils")

    foreach ($dir in $directories)
    {
        Write-Host "Processing directory: $dir"
        if (Test-Path $dir)
        {
            $packages = Get-ChildItem $dir -Directory
            foreach ($package in $packages)
            {
                $packagePath = $package.FullName
                Write-Host "Creating and updating package at: $package in $packagePath"

                # Call package functions
                Create-FlutterPackage -packagePath $packagePath -organization $ORGANIZATION
                Update-LibraryFiles -packagePath $packagePath
                Update-PubspecYaml -packagePath $packagePath
                Reset-TestFiles -packagePath $packagePath
                
#                # Clean up imports and boilerplate code
#                Invoke-DartFix -packagePath $packagePath

            }
        }
    }
}


