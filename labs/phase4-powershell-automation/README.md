# Phase 4: PowerShell Automation & Scripting

Built three practical L1/L2 IT support scripts and ran them against `DC01.CORP.LEVEL` to automate user onboarding, audit Active Directory accounts, and grab quick server health snapshots.

> Note: Keeping Azure for Students reserved for AZ-104 study, so cloud automation is deferred for now.

## Scripts

All scripts and the sample input CSV are in [`./scripts/`](./scripts/).

### Lab 4A: Bulk User Onboarding (`New-ADUsersFromCSV.ps1`)
Reads `users.csv`, creates each user in their department OU under `corp.level`, enforces `ChangePasswordAtLogon`, and skips existing accounts to avoid duplicate errors.

- **Input:** `users.csv` (`spatel` in `IT`, `mchen` in `Finance`)
- **Result:** Created both accounts in the right OUs with temporary passwords and first-logon reset enforced.

![Bulk User Onboarding](./screenshots/01-bulk-onboarding.png)

### Lab 4B: AD Health & Audit Report (`Get-ADHealthReport.ps1`)
Queries accounts under `OU=Departments,DC=corp,DC=level` for locked-out, disabled, inactive (90+ days), or never-logged-on users, prints a summary table, and exports `ad-audit-report.csv`.

- **Result:** Flagged test accounts and exported the full audit report to CSV.

![AD Health Report](./screenshots/02-ad-health-report.png)

### Lab 4C: System Health Snapshot (`Get-SystemHealth.ps1`)
Collects hostname, OS version, uptime, RAM usage, `C:` free space, and status for core services (`ADWS`, `DNS`, `NTDS`, `Spooler`) in one command for fast L1 triage.

- **Result:** Returned a clean system summary and confirmed key services were running on `DC01`.

![System Health Snapshot](./screenshots/03-system-health.png)