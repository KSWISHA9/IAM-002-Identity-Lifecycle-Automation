# Rollback Strategy

Rollback is planned around pre-change evidence.

For destructive actions, the automation records:

- Ticket ID
- User identity
- Original distinguished name
- Original group membership
- Action performed
- Result

Future versions will generate rollback CSV files automatically.
