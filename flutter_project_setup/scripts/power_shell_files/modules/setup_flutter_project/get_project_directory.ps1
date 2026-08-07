
# Function to get the default project directory and name
function Get-ProjectDirectory
{
    $currentDir = Get-Item $PSScriptRoot


    Write-Host "currentDir: $currentDir"
    # Get the directory three levels up from the script location (i.e., 'test_project')
    $projectDir = $currentDir.Parent.Parent.Parent.Parent.Parent
    Write-Host "currentDir: $currentDir projectDir: $projectDir"

    # Get the project name from the directory
    $projectName = $projectDir.Name
    $projectDir = $projectDir.FullName

    # Return details as a hashtable
    return @{ Dir = $projectDir; Name = $projectName }
}

