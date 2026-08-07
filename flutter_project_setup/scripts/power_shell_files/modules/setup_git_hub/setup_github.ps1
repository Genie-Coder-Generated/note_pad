. .\flutter_project_setup\scripts\power_shell_files\modules\setup_git_hub\get_git_hub_username.ps1
. .\flutter_project_setup\scripts\power_shell_files\modules\setup_git_hub\get_git_hub_repository_url.ps1
. .\flutter_project_setup\scripts\power_shell_files\modules\setup_git_hub\initialize_git_repository.ps1

# setup_github.ps1

function Setup-GitHubRepository
{
    Write-Host "`n🔧 Setting up GitHub repository..." -ForegroundColor Cyan

    # Get GitHub username
    $githubUsername = Get-GitHubUsername

    # Get full Git URL from username
    $gitUrl = Get-GitHubRepositoryUrl -githubUsername $githubUsername

    # Initialize and push local Git repo
    Initialize-GitRepository -gitUrl $gitUrl

    Write-Host "`n✅ GitHub repository initialized and pushed: $gitUrl" -ForegroundColor Green
    
    
}

