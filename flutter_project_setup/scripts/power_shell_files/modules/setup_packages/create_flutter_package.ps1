
# Function to create an individual package
function Create-FlutterPackage
{
    param([string]$packagePath, [string]$organization)

    $packagePubspec = "$packagePath/pubspec.yaml"

    if (Test-Path $packagePubspec)
    {
        Write-Host "Package '$packagePath' already exists. Skipping..."
    }
    else
    {
        # If organization is provided, include it in the Flutter command
        if ($organization -and $organization -ne "")
        {
            flutter create --template=package --org $organization $packagePath
            Write-Host "Created package: $packagePath with ORGANIZATION: $organization"
        }
        else
        {
            flutter create --template=package $packagePath
            Write-Host "Created package: $packagePath (No organization specified)"
        }

        # Run flutter pub get
        flutter pub get --directory $packagePath
    }
}


