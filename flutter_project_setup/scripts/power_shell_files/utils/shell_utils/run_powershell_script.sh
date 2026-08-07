#!/bin/bash

run_powershell_script() {
  local script_path="$1"
  local project_root="$2"

  echo "▶️ Running PowerShell script: $script_path"

  # Use pwsh if installed (PowerShell Core), otherwise fallback to Windows PowerShell
  if command -v pwsh >/dev/null 2>&1; then
    pwsh -NoProfile -ExecutionPolicy Bypass -File "$script_path" -basePath "$project_root"
  elif command -v powershell >/dev/null 2>&1; then
    powershell -NoProfile -ExecutionPolicy Bypass -File "$script_path" -basePath "$project_root"
  else
    echo "❌ PowerShell is not installed or not in PATH."
    exit 1
  fi
}

