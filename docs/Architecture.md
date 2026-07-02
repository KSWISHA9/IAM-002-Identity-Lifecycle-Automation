# Architecture

IAM-002 follows a source-of-truth driven identity lifecycle model.

```text
HR System / Source of Truth
        |
        v
ServiceNow-Style Ticket
        |
        v
Approval Status Check
        |
        v
IAM Validation Engine
        |
        v
JML Automation
        |
        v
Active Directory
        |
        v
Microsoft Entra ID / Graph / SCIM
        |
        v
Audit and Compliance Reporting
```

This project connects to the broader OmniVerse portfolio:

- INFRA-001 built the enterprise AD foundation.
- IAM-001 connected identity to Microsoft Entra ID.
- IAM-002 automates the identity lifecycle.
- IAM-003 integrates applications through SSO and provisioning.
