# Phase 3: Active Directory & Group Policy

Built a single-VM Domain Controller (`DC01.CORP.LEVEL`) on Windows Server 2025 Evaluation in VirtualBox to practise on-prem identity, OUs, security groups, GPOs, and PowerShell user management without touching Azure credits yet.

> Note: Saving my Azure for Students account for AZ-104 study, so cloud identity (Microsoft Entra ID) is deferred for now.

## Setup

- **VM:** Windows Server 2025 Standard Evaluation (Desktop Experience) in VirtualBox
- **Domain:** `corp.level` (`DC01.CORP.LEVEL`)
- **Roles:** AD DS, DNS, File and Storage Services (all green in Server Manager)

![Server Manager with AD DS and DNS](./screenshots/01-dc-promoted.png)

## Lab 3A: OUs, Users & Security Groups

Set up a basic company structure in **Active Directory Users and Computers (`dsa.msc`)** tied to the simulated Phase 1 Jira tickets:

- Created `Departments` (with `IT` and `Finance` inside), `Security Groups`, and `Disabled Users`.
- Added **Jordan Lee** (`jlee`) in `IT` to mirror the `ITSD-1` lockout/reset ticket.
- Created the `Finance_Shared_Mailbox` global security group and added **Alex Rivera** (`arivera`) from `Finance` to mirror `ITSD-5`.

![ADUC OUs, Users and Groups](./screenshots/02-aduc-ous-users.png)

## Lab 3B: Account Lockout Group Policy

Edited **Default Domain Policy** in **Group Policy Management (`gpmc.msc`)** under *Computer Configuration → Policies → Windows Settings → Security Settings → Account Policies → Account Lockout Policy* and ran `gpupdate /force`:

- **Account lockout threshold:** Enabled (invalid logon attempts)
- **Account lockout duration:** `10 minutes`
- **Reset account lockout counter after:** `10 minutes`
- **Allow Administrator account lockout:** `Enabled`

![Account Lockout Policy](./screenshots/03-gpo-lockout-policy.png)

## Lab 3C: PowerShell Account Triage & Group Verification

Used PowerShell on `DC01` to inspect, unlock, and reset `jlee` (`ITSD-1`), force a password change on next logon, and confirm `Finance_Shared_Mailbox` membership (`ITSD-5`):

```powershell
Get-ADUser -Identity jlee -Properties LockedOut, PasswordLastSet | Select-Object Name, SamAccountName, LockedOut, PasswordLastSet
Unlock-ADAccount -Identity jlee
$NewPass = ConvertTo-SecureString "TempP@ss2026!" -AsPlainText -Force
Set-ADAccountPassword -Identity jlee -Reset -NewPassword $NewPass
Set-ADUser -Identity jlee -ChangePasswordAtLogon $true
Get-ADGroupMember -Identity "Finance_Shared_Mailbox" | Select-Object Name, SamAccountName
```
- Confirmed `jlee` showed `LockedOut : False` (`PasswordLastSet : 26/12/2026 5:37:37 AM`).
- Unlocked the account, reset the password, and flagged `ChangePasswordAtLogon`.
- Verified `Finance_Shared_Mailbox` returned `Alex Rivera` (`arivera`).

![PowerShell AD Triage](./screenshots/04-powershell-ad-triage.png)