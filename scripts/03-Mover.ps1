Import-Module ActiveDirectory

$Feed = ".\csv\hr-source-of-truth.csv"
$Log = ".\logs\mover-$(Get-Date -Format 'yyyyMMdd-HHmmss').log"
$BaseDN = "DC=corp,DC=omniverse,DC=com"

$DepartmentConfig = @{
    Engineering = @{ OU="OU=Users,OU=Engineering,OU=Departments,OU=OmniVerse,$BaseDN"; Groups=@("GG-Engineering") }
    Security    = @{ OU="OU=Users,OU=Security,OU=Departments,OU=OmniVerse,$BaseDN"; Groups=@("GG-Security") }
    IT          = @{ OU="OU=Users,OU=IT,OU=Departments,OU=OmniVerse,$BaseDN"; Groups=@("GG-IT","GG-HelpDesk") }
}

function Write-Log {
    param([string]$Message,[string]$Level="INFO")
    $Entry = "$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss') [$Level] $Message"
    Write-Host $Entry
    Add-Content $Log $Entry
}

Write-Log "IAM-002 Mover Automation Started"

$Rows = Import-Csv $Feed | Where-Object { $_.RequestType -eq "Mover" -and $_.ApprovalStatus -eq "Approved" }

foreach ($Row in $Rows) {
    Write-Log "----------------------------------------"
    Write-Log "Ticket: $($Row.TicketId)"
    Write-Log "Mover user: $($Row.SamAccountName)"
    Write-Log "New Department: $($Row.Department)"
    Write-Log "New Title: $($Row.JobTitle)"

    if (-not $DepartmentConfig.ContainsKey($Row.Department)) {
        Write-Log "Unsupported department: $($Row.Department)" "ERROR"
        continue
    }

    $TargetOU = $DepartmentConfig[$Row.Department].OU
    $TargetGroups = $DepartmentConfig[$Row.Department].Groups

    $User = Get-ADUser $Row.SamAccountName -Properties MemberOf -ErrorAction SilentlyContinue

    if (-not $User) {
        Write-Log "User not found: $($Row.SamAccountName)" "ERROR"
        continue
    }

    Set-ADUser $Row.SamAccountName `
        -Department $Row.Department `
        -Title $Row.JobTitle `
        -Office $Row.Office `
        -Description "Updated by IAM-002 Mover Automation | Ticket $($Row.TicketId)"

    Move-ADObject -Identity $User.DistinguishedName -TargetPath $TargetOU
    Write-Log "Moved user to $TargetOU"

    foreach ($Group in @("GG-Engineering","GG-Security","GG-IT","GG-HelpDesk")) {
        Remove-ADGroupMember -Identity $Group -Members $Row.SamAccountName -Confirm:$false -ErrorAction SilentlyContinue
    }

    foreach ($Group in $TargetGroups) {
        Add-ADGroupMember -Identity $Group -Members $Row.SamAccountName -ErrorAction SilentlyContinue
        Write-Log "Added $($Row.SamAccountName) to $Group"
    }

    Write-Log "Mover completed for $($Row.SamAccountName)"
}

Write-Log "IAM-002 Mover Automation Completed"
Write-Log "Log written to $Log"
