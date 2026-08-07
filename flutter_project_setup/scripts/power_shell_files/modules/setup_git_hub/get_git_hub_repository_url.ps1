

# Determine GitHub repository URL
function Get-GitHubRepositoryUrl {
    param($githubUsername)

    $gitInput = Read-Host "Enter your GitHub repository URL (or username) (default: $githubUsername)"
    if (-not $gitInput) {
        $gitInput = $githubUsername
    }

    if ($gitInput.StartsWith("https://") -or $gitInput.StartsWith("git@")) {
        return $gitInput
    }
    return "https://github.com/$gitInput/$PROJECT_NAME.git"
}
