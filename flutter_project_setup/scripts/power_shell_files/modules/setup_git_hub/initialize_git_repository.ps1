# Initialize a Git repository and set up remote
function Initialize-GitRepository
{
    param($gitUrl)
    git init
    git remote add origin $gitUrl
    git add .
    git commit -m "Initial commit for $PROJECT_NAME with packages."
    git branch -M main
    git push -u origin main
}

