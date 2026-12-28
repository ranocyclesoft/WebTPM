# Database scripts

The repository contains schema and stored-procedure migrations, not database data or `.bak` files.

Recommended cumulative EMKL deployment order:

1. `TPM_Invoice_EMKL_Normalize_Master_References.sql`
2. `TPM_Payment_EMKL_Normalize_Bank.sql`
3. `TPM_EMKL_Normalize_Transaction_Customers.sql`
4. `TPM_Invoice_EMKL_Development.sql`
5. `TPM_Receipt_EMKL_Edit.sql`
6. `TPM_WebTPM_Backend_Compatibility.sql`

Supporting scripts:

- `TPM_EMKL_Schema_Audit_ReadOnly.sql` performs a read-only schema audit.
- `TPM_Invoice_EMKL_FeeName_Source_Fix.sql` is a focused compatibility fix for an environment that already has the cumulative development migration.

The application also relies on the existing TPM baseline objects for journal pre-posting, spare-part approval, Order EMKL, and Admin EMKL fees. These contracts were verified against `TPM_25122026.bak` restored into an isolated local audit database. Always review target database drift before deployment.

`TPM_WebTPM_Backend_Compatibility.sql` makes blank posting filters optional and fixes atomic automatic-journal number assignment. It requires a SQL Server version that supports `CREATE OR ALTER PROCEDURE`.
