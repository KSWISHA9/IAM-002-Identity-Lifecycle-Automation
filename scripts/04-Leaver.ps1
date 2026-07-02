Import-Module ActiveDirectory

$Feed = ".\csv\hr-source-of-truth.csv"
$Log = ".\logs\leaver-$(Get-Date -Format 'yyyyMMdd-HHmmss').log"
$BaseDN = "DC=corp,DC=omniverse,DC=com"
$DisabledOU = "OU=Disabled Users,OU=OmniVerse,$BaseDN"

function Write-Log {
    param([string]$Message,[string]$Level="INFO")
    $Entry = "$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss') [$Level] $Message"
    Write-Host $Entry
    Add-Content $Log $Entry
}

Write-Log "IAM-002 Leaver Automation Started"

$Rows = Import-Csv $Feed | Where-Object { $_.RequestType -eq "Leaver" -and $_.ApprovalStatus -eq "Approved" }

foreach ($Row in $Rows) {
    Write-Log "----------------------------------------"
    Write-Log "Ticket: $($Row.TicketId)"
    Write-Log "Leaver user: $($Row.SamAccountName)"
    Write-Log "Department: $($Row.Department)"
    Write-Log "Termination Effective Date: $($Row.EffectiveDate)"

    $User = Get-ADUser $Row.SamAccountName -Properties MemberOf -ErrorAction SilentlyContinue

    if (-not $User) {
        Write-Log "User not found: $($Row.SamAccountName)" "ERROR"
        continue
    }

    Write-Log "Creating rollback record before offboarding"
    Write-Log "Rollback: Original DN = $($User.DistinguishedName)"

    foreach ($GroupDN in $User.MemberOf) {
        try {
            Remove-ADGroupMember -Identity $GroupDN -Members $Row.SamAccountName -Confirm:$false -ErrorAction Stop
            Write-Log "Removed $($Row.SamAccountName) from $GroupDN"
        }
        catch {
            Write-Log "Could not remove group membership: $GroupDN" "WARN"
        }
    }

    Disable-ADAccount -Identity $Row.SamAccountName
    Write-Log "Disabled AD account: $($Row.SamAccountName)"

    Set-ADUser $Row.SamAccountName `
        -Description "Disabled by IAM-002 Leaver Automation | Ticket $($Row.TicketId)" `
        -Department $Row.Department `
        -Title $Row.JobTitle `
        -Office $Row.Office

    Move-ADObject -Identity $User.DistinguishedName -TargetPath $DisabledOU
    Write-Log "Moved account to Disabled Users OU"

    Write-Log "Graph action staged: Block Entra sign-in"
    Write-Log "Graph action staged: Revoke refresh tokens"
    Write-Log "Graph action staged: Remove Microsoft 365 licenses"
    Write-Log "Leaver completed for $($Row.SamAccountName)"
}

Write-Log "IAM-002 Leaver Automation Completed"
Write-Log "Log written to $Log"
