$LogPath = ".\logs\identity-report-$(Get-Date -Format 'yyyyMMdd-HHmmss').log"

function Write-Log {
    param([string]$Message, [string]$Level = "INFO")
    $Entry = "{0} [{1}] {2}" -f (Get-Date -Format "yyyy-MM-dd HH:mm:ss"), $Level, $Message
    Write-Host $Entry
    Add-Content -Path $LogPath -Value $Entry
}

Write-Log "Starting Identity Lifecycle Report."

$Joiners = Import-Csv ".\csv\new-hires.csv"
$Movers  = Import-Csv ".\csv\movers.csv"
$Leavers = Import-Csv ".\csv\leavers.csv"

Write-Log "Joiner records found: $($Joiners.Count)"
Write-Log "Mover records found: $($Movers.Count)"
Write-Log "Leaver records found: $($Leavers.Count)"

Write-Log "Departments represented in Joiner feed:"
$Joiners | Group-Object Department | ForEach-Object {
    Write-Log "$($_.Name): $($_.Count)"
}

Write-Log "ServiceNow-style tickets reviewed:"
($Joiners.TicketId + $Movers.TicketId + $Leavers.TicketId) | ForEach-Object {
    Write-Log $_
}

Write-Log "Identity Lifecycle Report completed."
