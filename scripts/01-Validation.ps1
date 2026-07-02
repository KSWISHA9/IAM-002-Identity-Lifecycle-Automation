Import-Module ActiveDirectory

$Feed = ".\csv\hr-source-of-truth.csv"
$Log = ".\logs\validation-$(Get-Date -Format 'yyyyMMdd-HHmmss').log"

function Write-Log {
    param([string]$Message,[string]$Level="INFO")
    $Entry = "$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss') [$Level] $Message"
    Write-Host $Entry
    Add-Content $Log $Entry
}

$Required = "TicketId","RequestType","ApprovalStatus","RequestedBy","FirstName","LastName","Department","JobTitle","Manager","Office","EmployeeType","EffectiveDate"
$ValidDepartments = "Engineering","Security","IT","Finance","HR","Operations","Sales","Marketing","Executive","Legal"
$ValidRequestTypes = "Joiner","Mover","Leaver"

Write-Log "IAM-002 Validation Engine Started"
$Rows = Import-Csv $Feed

foreach ($Row in $Rows) {
    Write-Log "----------------------------------------"
    Write-Log "Ticket: $($Row.TicketId)"
    Write-Log "Request Type: $($Row.RequestType)"
    Write-Log "Approval Status: $($Row.ApprovalStatus)"

    $Failed = $false

    foreach ($Field in $Required) {
        if ([string]::IsNullOrWhiteSpace($Row.$Field)) {
            Write-Log "Missing required field: $Field" "ERROR"
            $Failed = $true
        }
    }

    if ($Row.RequestType -notin $ValidRequestTypes) {
        Write-Log "Invalid request type: $($Row.RequestType)" "ERROR"
        $Failed = $true
    }

    if ($Row.Department -notin $ValidDepartments) {
        Write-Log "Invalid department: $($Row.Department)" "ERROR"
        $Failed = $true
    }

    if ($Row.ApprovalStatus -ne "Approved") {
        Write-Log "Ticket not approved. Automation will not process this request." "WARN"
        $Failed = $true
    }

    if ($Failed) {
        Write-Log "Validation Result: FAILED"
    } else {
        Write-Log "Validation Result: PASSED"
    }
}

Write-Log "IAM-002 Validation Engine Completed"
Write-Log "Validation log written to $Log"
