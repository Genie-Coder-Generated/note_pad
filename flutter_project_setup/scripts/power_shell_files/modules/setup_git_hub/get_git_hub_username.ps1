# Fetch GitHub username from Git config or prompt user
function Get-GitHubUsername
{
    $username = git config --global user.name
    if (-not $username)
    {
        $username = Read-Host "Git username not detected. Please enter your GitHub username"
        git config --global user.name $username
    }
    return $username
}