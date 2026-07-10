# IAM-003 - Identity Lifecycle Automation

> OmniVerse Enterprise Engineering Portfolio

[Back to Portfolio](https://github.com/KSWISHA9)

![Microsoft Graph](https://img.shields.io/badge/Microsoft%20Graph-0078D4?style=for-the-badge&logo=microsoft&logoColor=white)
![PowerShell](https://img.shields.io/badge/PowerShell-5391FE?style=for-the-badge&logo=powershell&logoColor=white)
![Microsoft Entra ID](https://img.shields.io/badge/Microsoft%20Entra%20ID-0078D4?style=for-the-badge&logo=microsoft&logoColor=white)
![Lifecycle Automation](https://img.shields.io/badge/Lifecycle%20Automation-111827?style=for-the-badge&logo=githubactions&logoColor=white)

Identity lifecycle automation for Joiner-Mover-Leaver workflows using PowerShell and Microsoft Graph, with validation reporting and hybrid identity migration alignment.

---

## Table of Contents

- Business Request
- Architecture
- Evidence Links
- Evidence Gallery
- What This Proves
- Migration Alignment
- Skills Demonstrated
- Technologies
- Repository Structure
- Lessons Learned
- Future Enhancements
- Related Projects

---

## Business Request

OmniVerse required automated identity lifecycle management to eliminate manual provisioning errors, reduce access accumulation, and ensure consistent deprovisioning when users leave the organization.

The IAM team was tasked with building Joiner, Mover, and Leaver automation workflows using PowerShell and Microsoft Graph, validated against a controlled user population.

---

## Architecture

```mermaid
flowchart TD
    A[HR Trigger] --> B{Lifecycle Event}
    B -->|Joiner| C[Create Account]
    B -->|Mover| D[Update Attributes and Groups]
    B -->|Leaver| E[Disable and Deprovision]
    C --> F[Assign Groups and Licenses]
    D --> G[Update Department and Manager]
    D --> H[Adjust Group Memberships]
    E --> I[Disable Account]
    E --> J[Remove All Group Memberships]
    E --> K[Revoke Active Sessions]
    E --> L[Export Deprovisioning Report]
```

---

## Evidence Links

- [View all screenshots](screenshots/)
- [Review lifecycle scripts](scripts/)
- [Review workflow documentation](docs/)
- [Review IAM-007 migration alignment](https://github.com/KSWISHA9/IAM-007-Enterprise-Hybrid-Identity-Migration)

---

## Evidence Gallery

The screenshots below show the lifecycle automation workflow end to end: validation, joiner provisioning, RBAC assignment, mover updates, leaver deprovisioning, disabled-account verification, and lifecycle reporting.

### Validation Engine Output

![Validation engine output](screenshots/01-validation-engine-output.png)

Shows the pre-run validation engine confirming required CSV data, account attributes, and lifecycle workflow inputs before automation executes.

---

### Joiner Automation Output

![Joiner automation output](screenshots/02-joiner-automation-output.png)

Shows the joiner workflow creating new user accounts with standardized attributes, department data, manager mapping, and group assignment logic.

---

### AD Users Created

![AD users created](screenshots/03-ad-users-created.png)

Shows the created Active Directory users after joiner automation completed.

---

### Group Memberships Verified

![Group memberships verified](screenshots/04-group-memberships-verified.png)

Shows assigned group memberships after provisioning, validating that role-based access was applied correctly.

---

### Mover Automation Output

![Mover automation output](screenshots/05-mover-automation-output.png)

Shows the mover workflow updating user attributes and access when a department or role change occurs.

---

### Mover Access Verified

![Mover access verified](screenshots/06-mover-access-verified.png)

Shows post-mover access validation after group memberships and user attributes were updated.

---

### Leaver Automation Output

![Leaver automation output](screenshots/07-leaver-automation-output.png)

Shows the leaver workflow disabling accounts and preparing access removal for departing users.

---

### Disabled User Verified

![Leaver disabled user verified](screenshots/08-leaver-disabled-user-verified.png)

Shows the disabled account state after leaver automation completed.

---

### Identity Lifecycle Report

![Identity lifecycle report](screenshots/09-identity-lifecycle-report.png)

Shows the generated lifecycle report used to validate joiner, mover, and leaver results.

---

## What This Proves

- Built Joiner, Mover, and Leaver automation workflows using PowerShell and identity data inputs.
- Validated account creation, attribute updates, access changes, disabled-account state, and lifecycle reporting.
- Demonstrated RBAC-style group assignment and access cleanup across identity lifecycle events.
- Connected lifecycle automation to hybrid migration readiness and ImmutableID alignment.
- Produced evidence that automation results were validated after each lifecycle state change.

---

## Migration Alignment

This repository aligns with the IAM-007 hybrid identity migration case study by showing how lifecycle automation supports identity consistency before, during, and after migration work.

| Item | Detail |
|---|---|
| Related Migration | IAM-007 Enterprise Hybrid Identity Migration |
| Scope | 61 users aligned via Entra Connect hard-match workflow |
| Method | ImmutableID resolution and lifecycle validation |
| Outcome | Zero-error migration alignment and validated identity state |

See [IAM-007](https://github.com/KSWISHA9/IAM-007-Enterprise-Hybrid-Identity-Migration) for the full sanitized migration case study.

---

## Skills Demonstrated

- Identity Lifecycle Automation
- Joiner-Mover-Leaver Workflows
- Microsoft Graph PowerShell
- Bulk User Operations at Scale
- Group Membership Management
- License Assignment Automation
- Deprovisioning and Session Revocation
- Access Validation and Reporting
- Hybrid Migration Alignment
- ImmutableID Hard-Match Resolution

---

## Technologies

| Technology | Purpose |
|---|---|
| Microsoft Entra ID | Cloud identity platform |
| Microsoft Graph PowerShell | Automation and bulk operations |
| Active Directory | On-premises identity source |
| Microsoft Entra Connect | Hybrid synchronization |
| PowerShell 5.1 | Lifecycle automation scripts |

---

## Repository Structure

```text
IAM-003-Identity-Lifecycle-Automation/
|-- scripts/
|   |-- New-JoinerAccount.ps1
|   |-- Update-MoverAccount.ps1
|   |-- Remove-LeaverAccount.ps1
|   |-- Validate-LifecycleAccess.ps1
|   `-- Export-LifecycleReport.ps1
|-- docs/
|   |-- JML-Workflow.md
|   `-- Hard-Match-Runbook.md
|-- screenshots/
`-- README.md
```

---

## Lessons Learned

- Deprovisioning is harder than provisioning - most organizations have no defined standard process for it.
- Group membership removal must happen before account disable to prevent residual access through re-enablement.
- ImmutableID conflicts require a specific purge-and-resync sequence to resolve cleanly.
- Access validation reports should always run after lifecycle events to confirm zero residual access.

---

## Future Enhancements

- Microsoft Entra Lifecycle Workflows integration
- HR system trigger via Logic Apps or Azure Automation
- Manager self-service access requests
- Integration with IAM-005 Entitlement Management

---

## Related Projects

| Project | Description |
|---|---|
| [INFRA-001 Enterprise Active Directory](https://github.com/KSWISHA9/INFRA-001-Enterprise-Active-Directory-Infrastructure) | DNS, DHCP, OUs, GPOs, 2,000 users |
| [IAM-001 Hybrid Identity Engineering](https://github.com/KSWISHA9/IAM-001-Hybrid-Identity-Engineering) | Entra Connect, sync, hard/soft match |
| [IAM-002 Enterprise Application Onboarding](https://github.com/KSWISHA9/IAM-002-Enterprise-Application-Onboarding-SSO) | SAML, OIDC, OAuth, SCIM, Keycloak |
| [IAM-004 Conditional Access and Zero Trust](https://github.com/KSWISHA9/IAM-004-Conditional-Access-Zero-Trust) | MFA, CA policies, named locations |
| [IAM-005 Identity Governance](https://github.com/KSWISHA9/IAM-005-Identity-Governance) | PIM, Access Reviews, Entitlement Management |
| [IAM-006 Identity Operations and Risk Analytics](https://github.com/KSWISHA9/IAM-006-Enterprise-Identity-Operations-Risk-Analytics) | Risk scoring, dashboards, remediation |
| [IAM-007 Enterprise Hybrid Identity Migration](https://github.com/KSWISHA9/IAM-007-Enterprise-Hybrid-Identity-Migration) | Hybrid identity migration case study, 61 users |

---

Created by **Keshawn Lynch**
