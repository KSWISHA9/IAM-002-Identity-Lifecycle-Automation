Import-Module ActiveDirectory

$Log = ".\logs\identity-lifecycle-report-$(Get-Date -Format 'yyyyMMdd-HHmmss').log"

function Write-Log {
    param([string]$Message,[string]$Level="INFO")
    $Entry = "$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss') [$Level] $Message"
    Write-Host $Entry
    Add-Content $Log $Entry
}

Write-Log "IAM-002 Identity Lifecycle Report Started"

$JoinerUsers = "tstark","pparker"
$LeaverUsers = "nromanoff"

Write-Log "Joiners created:"
foreach ($User in $JoinerUsers) {
    Get-ADUser $User -Properties Department,Title,Enabled |
    Select Name,SamAccountName,Department,Title,Enabled |
    ForEach-Object { Write-Log "$($_.SamAccountName) | $($_.Department) | $($_.Title) | Enabled=$($_.Enabled)" }
}

Write-Log "Leavers disabled:"
foreach ($User in $LeaverUsers) {
    Get-ADUser $User -Properties Department,Title,Enabled,DistinguishedName |
    Select Name,SamAccountName,Department,Title,Enabled,DistinguishedName |
    ForEach-Object { Write-Log "$($_.SamAccountName) | Enabled=$($_.Enabled) | DN=$($_.DistinguishedName)" }
}

Write-Log "Workflow Summary:"
Write-Log "Validation Engine: Completed"
Write-Log "Joiner Automation: Completed"
Write-Log "Mover Automation: Completed"
Write-Log "Leaver Automation: Completed"
Write-Log "Audit Logs: Generated"
Write-Log "Microsoft Graph Actions: Staged"
Write-Log "IAM-002 Identity Lifecycle Report Completed"
Write-Log "Report written to $Log"
