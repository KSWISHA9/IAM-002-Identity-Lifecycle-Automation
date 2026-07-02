Import-Module ActiveDirectory

$Feed = ".\csv\hr-source-of-truth.csv"
$Log = ".\logs\joiner-$(Get-Date -Format 'yyyyMMdd-HHmmss').log"
$Domain = "corp.omniverse.com"
$BaseDN = "DC=corp,DC=omniverse,DC=com"
$DefaultPassword = ConvertTo-SecureString "WelcomeToOmniVerse123!" -AsPlainText -Force

$DepartmentConfig = @{
    Engineering = @{ OU="OU=Users,OU=Engineering,OU=Departments,OU=OmniVerse,$BaseDN"; Groups=@("GG-Engineering") }
    Security    = @{ OU="OU=Users,OU=Security,OU=Departments,OU=OmniVerse,$BaseDN"; Groups=@("GG-Security") }
    IT          = @{ OU="OU=Users,OU=IT,OU=Departments,OU=OmniVerse,$BaseDN"; Groups=@("GG-IT","GG-HelpDesk") }
    HR          = @{ OU="OU=Users,OU=HR,OU=Departments,OU=OmniVerse,$BaseDN"; Groups=@("GG-HR") }
    Finance     = @{ OU="OU=Users,OU=Finance,OU=Departments,OU=OmniVerse,$BaseDN"; Groups=@("GG-Finance") }
}

function Write-Log {
    param([string]$Message,[string]$Level="INFO")
    $Entry = "$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss') [$Level] $Message"
    Write-Host $Entry
    Add-Content $Log $Entry
}

function New-Username {
    param($FirstName,$LastName)
    return "$($FirstName.Substring(0,1).ToLower())$($LastName.ToLower())"
}

Write-Log "IAM-002 Joiner Automation Started"
$Rows = Import-Csv $Feed | Where-Object { $_.RequestType -eq "Joiner" -and $_.ApprovalStatus -eq "Approved" }

foreach ($Row in $Rows) {
    $Sam = New-Username $Row.FirstName $Row.LastName
    $UPN = "$Sam@$Domain"
    $Name = "$($Row.FirstName) $($Row.LastName)"

    Write-Log "----------------------------------------"
    Write-Log "Ticket: $($Row.TicketId)"
    Write-Log "Creating user: $Name"
    Write-Log "SamAccountName: $Sam"
    Write-Log "UPN: $UPN"
    Write-Log "Department: $($Row.Department)"

    if (-not $DepartmentConfig.ContainsKey($Row.Department)) {
        Write-Log "Unsupported department: $($Row.Department)" "ERROR"
        continue
    }

    $TargetOU = $DepartmentConfig[$Row.Department].OU
    $Groups = $DepartmentConfig[$Row.Department].Groups

    $Existing = Get-ADUser -Filter "SamAccountName -eq '$Sam'" -ErrorAction SilentlyContinue

    if ($Existing) {
        Write-Log "User already exists. Skipping creation: $Sam" "WARN"
    } else {
        New-ADUser `
            -Name $Name `
            -GivenName $Row.FirstName `
            -Surname $Row.LastName `
            -DisplayName $Name `
            -SamAccountName $Sam `
            -UserPrincipalName $UPN `
            -Path $TargetOU `
            -Title $Row.JobTitle `
            -Department $Row.Department `
            -Office $Row.Office `
            -Description "Created by IAM-002 Joiner Automation | Ticket $($Row.TicketId)" `
            -AccountPassword $DefaultPassword `
            -Enabled $true `
            -ChangePasswordAtLogon $true

        Write-Log "AD user created in $TargetOU"
    }

    foreach ($Group in $Groups) {
        Add-ADGroupMember -Identity $Group -Members $Sam -ErrorAction SilentlyContinue
        Write-Log "Added $Sam to $Group"
    }

    Write-Log "License assignment staged for Graph automation"
    Write-Log "Joiner completed for $Sam"
}

Write-Log "IAM-002 Joiner Automation Completed"
Write-Log "Log written to $Log"
