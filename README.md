# IAM-002 — Identity Lifecycle Automation

## Overview

IAM-002 documents a live enterprise Joiner, Mover, Leaver, and Reporting automation workflow for the OmniVerse Active Directory environment.

This project demonstrates a realistic IAM lifecycle process using:

- HR source-of-truth data
- ServiceNow-style ticket IDs
- Approval validation
- Active Directory PowerShell automation
- OU placement
- Department-based group assignment
- Mover access changes
- Leaver disablement and access removal
- Rollback logging
- Microsoft Graph-ready cloud actions
- Audit reporting

---

## Business Request

Human Resources and IT Operations requested a standardized identity lifecycle workflow to reduce manual account administration, improve access accuracy, support auditability, and ensure joiners, movers, and leavers are processed consistently.

---

## Enterprise JML Architecture

```text
HR Source of Truth
        |
        v
ServiceNow-Style Request
        |
        v
Approval Status Check
        |
        v
IAM Validation Engine
        |
        +--> Joiner Automation
        +--> Mover Automation
        +--> Leaver Automation
        |
        v
Active Directory
        |
        v
Microsoft Entra ID / Graph Actions
        |
        v
Audit Logs and Reporting
```

---

## Workflows Implemented

| Workflow | Purpose | Status |
|---|---|---|
| Validation Engine | Validates HR feed, approval status, departments, and request type | Complete |
| Joiner | Creates approved new users in Active Directory and assigns groups | Complete |
| Mover | Updates department, title, OU placement, and access groups | Complete |
| Leaver | Disables account, removes access, moves user to Disabled Users OU | Complete |
| Reporting | Produces lifecycle summary and audit evidence | Complete |

---

## Source of Truth

The HR source-of-truth feed is represented by:

```text
csv/hr-source-of-truth.csv
```

The automation only processes rows where:

```text
ApprovalStatus = Approved
```

Pending requests are logged and skipped. This simulates enterprise approval control before identity changes are executed.

---

## Active Directory Integration

The automation was validated against the OmniVerse Active Directory domain:

```text
corp.omniverse.com
```

Joiner and mover accounts are placed in the existing department OU structure:

```text
OU=Users,OU=<Department>,OU=Departments,OU=OmniVerse,DC=corp,DC=omniverse,DC=com
```

Leaver accounts are moved to:

```text
OU=Disabled Users,OU=OmniVerse,DC=corp,DC=omniverse,DC=com
```

---

## Access Mapping

| Department | Groups |
|---|---|
| Engineering | GG-Engineering |
| Security | GG-Security |
| IT | GG-IT, GG-HelpDesk |
| HR | GG-HR |
| Finance | GG-Finance |

---

## Lifecycle Evidence

### 1. Validation Engine Output

![Validation Engine Output](screenshots/01-validation-engine-output.png)

The validation engine processed the HR source-of-truth feed, confirmed approved requests, and blocked a pending mover request.

---

### 2. Joiner Automation Output

![Joiner Automation Output](screenshots/02-joiner-automation-output.png)

The Joiner workflow created approved AD users, placed them into the correct department OUs, assigned groups, and staged license actions.

---

### 3. AD Users Created and Verified

![AD Users Created](screenshots/03-ad-users-created.png)

AD verification confirmed created users, UPNs, departments, titles, office locations, and ticket metadata.

---

### 4. Group Memberships Verified

![Group Memberships Verified](screenshots/04-group-memberships-verified.png)

Group membership verification confirmed department-based access assignment.

---

### 5. Mover Automation Output

![Mover Automation Output](screenshots/05-mover-automation-output.png)

The Mover workflow updated Peter Parker from IT to Engineering and changed his access accordingly.

---

### 6. Mover Access Verified

![Mover Access Verified](screenshots/06-mover-access-verified.png)

Verification confirmed Peter Parker's updated department, title, description, OU placement, and Engineering group membership.

---

### 7. Leaver Automation Output

![Leaver Automation Output](screenshots/07-leaver-automation-output.png)

The Leaver workflow removed access, disabled Natasha Romanoff's AD account, moved the account to the Disabled Users OU, and staged cloud offboarding actions.

---

### 8. Disabled User Verified

![Disabled User Verified](screenshots/08-leaver-disabled-user-verified.png)

Verification confirmed Natasha Romanoff was disabled and moved to the Disabled Users OU.

---

### 9. Identity Lifecycle Report

![Identity Lifecycle Report](screenshots/09-identity-lifecycle-report.png)

The reporting workflow summarized Joiner, Mover, Leaver, audit logging, and staged Microsoft Graph actions.

---

## Validation Summary

| Control | Result |
|---|---|
| HR source-of-truth feed processed | Passed |
| Approval status enforced | Passed |
| Pending request skipped | Passed |
| Joiner users created in AD | Passed |
| Department OU placement completed | Passed |
| Group assignment completed | Passed |
| Mover updated department/title/access | Passed |
| Leaver removed access | Passed |
| Leaver disabled and moved account | Passed |
| Rollback context logged | Passed |
| Microsoft Graph actions staged | Passed |
| Audit report generated | Passed |

---

## Microsoft Graph-Ready Actions

The live AD workflow stages future Microsoft Graph actions, including:

- Microsoft 365 license assignment
- Blocking Entra sign-in
- Revoking refresh tokens
- Removing licenses during offboarding
- Cloud-side lifecycle reporting

---

## Rollback Strategy

The Leaver workflow records rollback context before destructive actions, including the original distinguished name before the account is moved.

Future rollback improvements include:

- Exporting pre-change group membership
- Re-adding groups from rollback file
- Restoring OU placement
- Restoring account status
- Ticket-based rollback approval

---

## Skills Demonstrated

- Identity Lifecycle Management
- Joiner / Mover / Leaver Automation
- Active Directory PowerShell
- HR Source-of-Truth Design
- ServiceNow-Style Ticket Processing
- Approval-Based Workflow Control
- OU Placement
- RBAC Group Mapping
- Offboarding Controls
- Audit Logging
- Rollback Planning
- Microsoft Graph Integration Planning
- Enterprise IAM Documentation

---

## Future Enhancements

- Live Microsoft Graph license assignment
- Entra Connect delta sync trigger
- Manager attribute lookup and assignment
- Email notifications to HR and managers
- ServiceNow API integration
- CSV rollback package generation
- Access review integration
- Dynamic group automation
- Sentinel monitoring for lifecycle events

