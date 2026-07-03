# IAM-003 - Identity Lifecycle Automation

> OmniVerse Enterprise Engineering Portfolio

[Back to Portfolio](https://github.com/KSWISHA9)

Identity lifecycle automation for Joiner-Mover-Leaver workflows using PowerShell and Microsoft Graph - including a real production hybrid identity migration for MileHighKids.

---

## Table of Contents

- Business Request
- Architecture
- Walkthrough
- Production Engagement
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

## Walkthrough

![Joiner Workflow](screenshots/01-joiner-workflow.png)

Joiner automation executed via PowerShell and Microsoft Graph - new user accounts created with correct department, manager, license, and group memberships in under 30 seconds.

---

![Mover Workflow](screenshots/02-mover-workflow.png)

Mover workflow validated - department transfer triggered automatic group membership changes, manager reassignment, and attribute updates with an audit log exported.

---

![Leaver Workflow](screenshots/03-leaver-workflow.png)

Leaver automation executed - account disabled, all group memberships removed, active sessions revoked, and a deprovisioning report generated confirming zero residual access.

---

![Access Validation Report](screenshots/04-access-validation.png)

Post-lifecycle access validation confirming no orphaned accounts, no excessive memberships, and no disabled accounts retaining active group assignments.

---

![Microsoft Graph Output](screenshots/05-graph-output.png)

Microsoft Graph PowerShell bulk operations output showing user creation, attribute assignment, and group membership changes executed at scale with zero errors.

---

## Production Engagement

This repository includes real work from a client engagement for MileHighKids - a production hybrid identity migration from hamptonroadshs.org to milehighkids.org.

| Item | Detail |
|---|---|
| Client | MileHighKids |
| Scope | 61 users hard-matched via Entra Connect |
| Method | ImmutableID resolution via Microsoft Graph PATCH |
| Outcome | Zero errors, zero user disruption |

See IAM-007 for the full production migration documentation.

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
- Real Production Migration Experience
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
ss scripts/
ss     New-JoinerAccount.ps1
ss     Update-MoverAccount.ps1
ss     Remove-LeaverAccount.ps1
ss     Validate-LifecycleAccess.ps1
ss     Export-LifecycleReport.ps1
ss docs/
ss     JML-Workflow.md
ss     Hard-Match-Runbook.md
ss screenshots/
ss README.md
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
| [IAM-003 Identity Lifecycle Automation](https://github.com/KSWISHA9/IAM-003-Identity-Lifecycle-Automation) | Joiner-Mover-Leaver, Graph, RBAC |
| [IAM-004 Conditional Access and Zero Trust](https://github.com/KSWISHA9/IAM-004-Conditional-Access-Zero-Trust) | MFA, CA policies, named locations |
| [IAM-005 Identity Governance](https://github.com/KSWISHA9/IAM-005-Identity-Governance) | PIM, Access Reviews, Entitlement Management |
| [IAM-006 Identity Operations and Risk Analytics](https://github.com/KSWISHA9/IAM-006-Enterprise-Identity-Operations-Risk-Analytics) | Risk scoring, dashboards, remediation |
| [IAM-007 Enterprise Hybrid Identity Migration](https://github.com/KSWISHA9/IAM-007-Enterprise-Hybrid-Identity-Migration) | Real production migration, 61 users |

---

Created by **Keshawn Lynch**
