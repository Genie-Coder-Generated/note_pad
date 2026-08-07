#!/bin/bash

PROJECT_ROOT="$(dirname "$0")"
PS_SCRIPT_PATH="$PROJECT_ROOT/flutter_project_setup/scripts/power_shell_files/setup_project.ps1"

source "$PROJECT_ROOT/flutter_project_setup/scripts/power_shell_files/utils/shell_utils/run_powershell_script.sh"


# Usage example:
run_powershell_script "$PS_SCRIPT_PATH" "$PROJECT_ROOT"

# Pause for user input
read -rp "Press Enter to continue..."



