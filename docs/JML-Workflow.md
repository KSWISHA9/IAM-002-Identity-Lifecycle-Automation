# JML Workflow

## Joiner

1. HR creates an approved new-hire request.
2. IAM validation checks request type, approval status, department, and required identity fields.
3. Automation generates username and UPN.
4. AD user is created in the correct department Users OU.
5. Department groups are assigned.
6. License action is staged for Microsoft Graph.
7. Audit log is generated.

## Mover

1. HR creates an approved transfer or promotion request.
2. IAM validation checks request type, approval status, department, and existing user reference.
3. AD attributes are updated.
4. User is moved to the new department Users OU.
5. Old department groups are removed.
6. New department groups are assigned.
7. Audit log is generated.

## Leaver

1. HR creates an approved termination request.
2. Automation records rollback context.
3. Existing group memberships are removed.
4. AD account is disabled.
5. Account is moved to the Disabled Users OU.
6. Microsoft Graph offboarding actions are staged.
7. Audit log is generated.
