param(
    [Parameter(Mandatory = $true)]
    [string]$CsvPath,

    [switch]$WhatIfMode
)

$Domain = "omniverse.local"
$LogPath = ".\logs\joiner-run-$(Get-Date -Format 'yyyyMMdd-HHmmss').log"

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

function New-Username {
    param([string]$FirstName, [string]$LastName)
    return "$($FirstName.Substring(0,1).ToLower())$($LastName.ToLower())"
}

$Users = Import-Csv $CsvPath
Write-Log "Starting Joiner workflow."

foreach ($User in $Users) {
    Write-Log "Processing $($User.FirstName) $($User.LastName)"

    $Username = New-Username -FirstName $User.FirstName -LastName $User.LastName
    $UPN = "$Username@$Domain"

    if (-not $DepartmentGroups.ContainsKey($User.Department)) {
        Write-Log "Unknown department: $($User.Department)" "ERROR"
        continue
    }

    $Groups = $DepartmentGroups[$User.Department]

    Write-Log "Generated Username: $Username"
    Write-Log "Generated UPN: $UPN"
    Write-Log "Ticket: $($User.TicketId)"
    Write-Log "Assigned Groups: $($Groups -join ', ')"

    if ($WhatIfMode) {
        Write-Log "WHATIF: Would create AD user $UPN"
        Write-Log "WHATIF: Would assign groups $($Groups -join ', ')"
        Write-Log "WHATIF: Would assign license based on department"
    } else {
        Write-Log "LIVE PLACEHOLDER: AD/Graph provisioning would run here."
    }

    Write-Log "Completed Joiner workflow for $UPN"
}

Write-Log "Joiner workflow completed."
