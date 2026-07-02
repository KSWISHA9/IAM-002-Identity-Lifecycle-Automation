param(
    [Parameter(Mandatory = $true)]
    [string]$CsvPath,

    [switch]$WhatIfMode
)

$LogPath = ".\logs\leaver-run-$(Get-Date -Format 'yyyyMMdd-HHmmss').log"

function Write-Log {
    param([string]$Message, [string]$Level = "INFO")
    $Entry = "{0} [{1}] {2}" -f (Get-Date -Format "yyyy-MM-dd HH:mm:ss"), $Level, $Message
    Write-Host $Entry
    Add-Content -Path $LogPath -Value $Entry
}

$Users = Import-Csv $CsvPath
Write-Log "Starting Leaver workflow."

foreach ($User in $Users) {
    Write-Log "Processing leaver: $($User.SamAccountName)"
    Write-Log "Ticket: $($User.TicketId)"
    Write-Log "Department: $($User.Department)"
    Write-Log "Termination Date: $($User.TerminationDate)"
    Write-Log "Reason: $($User.Reason)"
    Write-Log "Manager: $($User.Manager)"

    if ($WhatIfMode) {
        Write-Log "WHATIF: Would disable AD account $($User.SamAccountName)"
        Write-Log "WHATIF: Would block Entra sign-in"
        Write-Log "WHATIF: Would revoke refresh tokens"
        Write-Log "WHATIF: Would remove group memberships"
        Write-Log "WHATIF: Would remove Microsoft 365 licenses"
        Write-Log "WHATIF: Would move account to Disabled Users OU"
        Write-Log "WHATIF: Would create rollback record before changes"
    } else {
        Write-Log "LIVE PLACEHOLDER: AD/Graph leaver changes would run here."
    }

    Write-Log "Completed Leaver workflow for $($User.SamAccountName)"
}

Write-Log "Leaver workflow completed."
