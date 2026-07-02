param(
    [Parameter(Mandatory = $true)]
    [string]$CsvPath,

    [switch]$WhatIfMode
)

$LogPath = ".\logs\mover-run-$(Get-Date -Format 'yyyyMMdd-HHmmss').log"

$DepartmentGroups = @{
    "Engineering" = @("Engineering-Users", "VPN-Users", "M365-E3")
    "Security"    = @("Security-Users", "VPN-Users", "M365-E5")
    "IT"          = @("IT-Users", "HelpDesk-Users", "M365-E3")
}

function Write-Log {
    param([string]$Message, [string]$Level = "INFO")
    $Entry = "{0} [{1}] {2}" -f (Get-Date -Format "yyyy-MM-dd HH:mm:ss"), $Level, $Message
    Write-Host $Entry
    Add-Content -Path $LogPath -Value $Entry
}

$Users = Import-Csv $CsvPath
Write-Log "Starting Mover workflow."

foreach ($User in $Users) {
    Write-Log "Processing mover: $($User.SamAccountName)"
    Write-Log "Ticket: $($User.TicketId)"
    Write-Log "Department Change: $($User.OldDepartment) -> $($User.NewDepartment)"
    Write-Log "Title Change: $($User.OldTitle) -> $($User.NewTitle)"

    if (-not $DepartmentGroups.ContainsKey($User.NewDepartment)) {
        Write-Log "Unknown target department: $($User.NewDepartment)" "ERROR"
        continue
    }

    $NewGroups = $DepartmentGroups[$User.NewDepartment]

    if ($WhatIfMode) {
        Write-Log "WHATIF: Would update department and title for $($User.SamAccountName)"
        Write-Log "WHATIF: Would remove old department groups"
        Write-Log "WHATIF: Would assign new groups: $($NewGroups -join ', ')"
        Write-Log "WHATIF: Would update manager to $($User.Manager)"
    } else {
        Write-Log "LIVE PLACEHOLDER: AD/Graph mover changes would run here."
    }

    Write-Log "Completed Mover workflow for $($User.SamAccountName)"
}

Write-Log "Mover workflow completed."
