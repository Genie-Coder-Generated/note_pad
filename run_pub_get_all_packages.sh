#!/bin/bash

# Get the actual project root
PROJECT_ROOT="$(dirname "$0")"

# Path to the PowerShell entry script
PS_SCRIPT_PATH="$PROJECT_ROOT/flutter_project_setup/scripts/power_shell_files/modules/upgrade_pub_dependencies/pub_get_all_packages.ps1"

# Load the PowerShell script runner
source "$PROJECT_ROOT/flutter_project_setup/scripts/power_shell_files/utils/shell_utils/run_powershell_script.sh"


# Run the PowerShell script and pass the project root
run_powershell_script "$PS_SCRIPT_PATH" "$PROJECT_ROOT"

# Pause for user input
read -rp "Press Enter to continue..."



