# IT Support & Systems Administration Homelab

I come from a software development background and built this repo to practise hands-on IT support, troubleshooting, and systems administration step by step.

> Note: The Jira tickets (`ITSD-1` to `ITSD-5`) are simulated support scenarios I created to practise handling tickets, writing notes, and escalating issues. The Windows, networking, Active Directory, and PowerShell labs are things I'm running directly on my own machine/lab setup.

## Progress

- [x] **Phase 1: Service Desk & Ticketing (Jira)** — Created and documented 5 support tickets (`ITSD-1` to `ITSD-5`), including an L2 escalation.
- [ ] **Phase 2: Windows & Networking** — Running local network diagnostics (`ipconfig`, `nslookup`, `tracert`), Event Viewer, and Windows Services checks.
- [ ] **Phase 3: Active Directory & Entra ID** — Setting up users, password resets, security groups, and Group Policy.
- [ ] **Phase 4: PowerShell & Azure** — Writing basic admin scripts and practising Azure VM/network basics.

## Phase 1: Jira Support Tickets (Simulated)

Full notes, troubleshooting steps, and replies for each ticket are in [`tickets/itsm-ticket-log.md`](tickets/itsm-ticket-log.md).

| Ticket | Issue | Type | Priority | Status |
| :--- | :--- | :--- | :--- | :--- |
| **ITSD-1** | Account Locked Out - Cannot Sign In to Microsoft 365 Before Client Meeting | Incident | High | Done |
| **ITSD-2** | Wi-Fi Connected, No Internet Access - Floor 2 Laptop | Incident | Medium | Done |
| **ITSD-3** | Outlook Desktop Client Stuck on "Disconnected" | Incident | Medium | Done |
| **ITSD-4** | Corporate VPN Disconnecting Every 10 Minutes for Multiple Remote Staff | Incident | High | Escalated (L2) |
| **ITSD-5** | New Starter Access Request - Finance Shared Mailbox & Teams Channel | Service Request | Low | Done |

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
└── screenshots/