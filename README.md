# IT Support & Systems Administration Homelab

I come from a software development background and built this repo to practise hands-on IT support, troubleshooting, and systems administration step by step.

> Note: The Jira tickets (`ITSD-1` to `ITSD-5`) are simulated support scenarios I created to practise handling tickets, writing notes, and escalating issues. The Windows, networking, Active Directory, and PowerShell labs are things I'm running directly on my own machine/lab setup.

## Progress

- [x] **Phase 1: Service Desk & Ticketing (Jira)** - Created and documented 5 support tickets (`ITSD-1` to `ITSD-5`), including an L2 escalation.
- [x] **Phase 2: Windows & Networking** - TCP/IP, DNS break-and-fix, Event Viewer, and `Spooler` recovery in [`labs/phase2-windows-networking/README.md`](labs/phase2-windows-networking/README.md).
- [x] **Phase 3: Active Directory & Entra ID** - Setting up users, password resets, security groups, and Group Policy.
- [x] **Phase 4: PowerShell Automation** - Built commented scripts for bulk AD onboarding, account auditing, and system health checks in [`labs/phase4-powershell-automation/README.md`](labs/phase4-powershell-automation/README.md). *(Azure deferred for AZ-104.)*

## Phase 1: Jira Support Tickets (Simulated)

Full notes, troubleshooting steps, and replies for each ticket are in [`tickets/itsm-ticket-log.md`](tickets/itsm-ticket-log.md).

| Ticket | Issue | Type | Priority | Status |
| :--- | :--- | :--- | :--- | :--- |
| **ITSD-1** | Account Locked Out - Cannot Sign In to Microsoft 365 Before Client Meeting | Incident | High | Done |
| **ITSD-2** | Wi-Fi Connected, No Internet Access - Floor 2 Laptop | Incident | Medium | Done |
| **ITSD-3** | Outlook Desktop Client Stuck on "Disconnected" | Incident | Medium | Done |
| **ITSD-4** | Corporate VPN Disconnecting Every 10 Minutes for Multiple Remote Staff | Incident | High | Escalated (L2) |
| **ITSD-5** | New Starter Access Request - Finance Shared Mailbox & Teams Channel | Service Request | Low | Done |

## Phase 2: Windows & Networking Labs

Write-ups and screenshots are in [`labs/phase2-windows-networking/README.md`](labs/phase2-windows-networking/README.md):

- **Lab 1:** TCP/IP, DHCP renewal, 4-layer `ping`, and ARP checks
- **Lab 2:** DNS break-and-fix (`192.0.2.1` vs `8.8.8.8`) and `Test-NetConnection`
- **Lab 3:** System log triage with `Get-WinEvent` (`3503`, `12`, `20`)
- **Lab 4:** `Print Spooler` stop/start recovery and SCM log check

## Phase 3: Active Directory & Group Policy

Write-ups and screenshots are in [`labs/phase3-active-directory/README.md`](labs/phase3-active-directory/README.md):

- **Lab 3A:** OUs (`Departments`, `Security Groups`, `Disabled Users`), test users (`jlee`, `arivera`), and `Finance_Shared_Mailbox` group
- **Lab 3B:** Default Domain Policy account lockout settings (`10 minutes` duration/reset)
- **Lab 3C:** PowerShell lockout check, unlock, password reset, and group verification

## Phase 4: PowerShell Automation

Scripts and screenshots are in [`labs/phase4-powershell-automation/README.md`](labs/phase4-powershell-automation/README.md):

- **Lab 4A:** `New-ADUsersFromCSV.ps1` - bulk user onboarding from CSV
- **Lab 4B:** `Get-ADHealthReport.ps1` - locked-out, disabled, and inactive account audit to CSV
- **Lab 4C:** `Get-SystemHealth.ps1` - quick L1 server health and service status check

## Screenshots

![Jira Service Desk Queue](screenshots/01-jira-queue.png)

<details>
<summary><strong>More screenshots (ITSD-1 resolved & ITSD-4 L2 escalation)</strong></summary>

#### ITSD-1: Resolved Account Lockout
![ITSD-1 Details](screenshots/02a-itsd1-details.png)
![ITSD-1 Notes and Reply](screenshots/02b-itsd1-comments.png)

#### ITSD-4: L2 Network Escalation
![ITSD-4 Escalation Details](screenshots/03a-itsd4-escalation.png)
![ITSD-4 Escalation Notes](screenshots/03b-itsd4-comments.png)

</details>

## Folder Structure

```text
it-support-homelab/
├── README.md
├── tickets/itsm-ticket-log.md
├── labs/
│   ├── phase2-windows-networking/
│   │   ├── README.md
│   │   └── screenshots/
│   ├── phase3-active-directory/
│   │   ├── README.md
│   │   └── screenshots/
│   └── phase4-powershell-automation/
│       ├── README.md
│       ├── scripts/
│       └── screenshots/
└── screenshots/