# WebTPM

This repository is self-contained for application development and includes:

- the ASP.NET Web Forms application (`WebTPM.vbproj`);
- the business/data-access library (`clsTPM/`);
- the reporting dataset library (`dsTPM/`);
- database deployment scripts (`database/migrations/`).

## Build

1. Restore NuGet packages:

   `MSBuild.exe WebTPM.sln /t:Restore /p:RestorePackagesConfig=true`

2. Build the solution:

   `MSBuild.exe WebTPM.sln /t:Build /p:Configuration=Debug /m`

Environment-specific credentials remain in the root `Web.config` and must be managed through the team's normal configuration/deployment process. The database backup and restored data are intentionally not committed because they contain environment data.

## Database deployment

Review and execute scripts in `database/migrations/` through the team's SQL Server deployment process. Back up the destination database before applying migrations. Do not run development migrations directly in production without review.

The source baseline was verified against the full `TPM` backup created on 25 December 2026. For EMKL migration order and scope, see `database/README.md`.
