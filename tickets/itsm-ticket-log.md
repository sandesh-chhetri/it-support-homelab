# ITSM Service Desk Ticket Log

> Note: These tickets are simulated L1/L2 Service Desk scenarios created in my Jira Service Management lab (`Enterprise IT Service Desk - ITSD`) to practise incident triage, troubleshooting notes, escalations, and user updates.

---

## ITSD-1: Account Locked Out - Cannot Sign In to Microsoft 365 Before Client Meeting

- **Type:** Incident
- **Priority:** High
- **Urgency / Impact:** High / Moderate (Limited)
- **Status:** Done
- **Environment:** Simulated Service Desk Scenario

### Issue Reported
User couldn't log into Microsoft 365 after entering the wrong password a few times following a recent password reset. They had a client presentation in 20 minutes and needed Teams and Outlook working quickly.

### Initial Checks
- Verified who the user was first using their employee ID and a callback to their registered mobile number.
- Checked if anyone else was having login issues (confirmed it was just this one user).

### Troubleshooting Steps (Simulated)
1. Checked Entra ID / Active Directory sign-in logs for the user's account.
2. Looked at the failed login attempts and source IPs to make sure it wasn't suspicious external activity.
3. Unlocked the account and set a temporary password with "require password change at next sign-in" turned on.
4. Checked that MFA on Microsoft Authenticator was still working properly.

### Findings
Sign-in logs showed 5 failed password attempts from the user's normal IP address, which triggered an automatic smart lockout. No unfamiliar locations or IPs showed up.

### Resolution
Unlocked the account and gave the user a temporary password. Stayed on the call while they created a new password, approved the MFA prompt, and confirmed they could open Outlook and Teams before their meeting.

### Customer Reply
> Hi, thanks for calling in. I've unlocked your account and reset your password so you can get back into Teams and Outlook in time for your client meeting. Since you confirmed you're signed in and everything is working, I'll close this ticket off now. Good luck with the presentation!

### What I Learned
- Always verify the user's identity before unlocking an account or resetting a password, even if they are in a rush.
- Checking sign-in logs and IP addresses first helps confirm whether a lockout is just a forgotten password or something suspicious.

---

## ITSD-2: Wi-Fi Connected, No Internet Access - Floor 2 Laptop

- **Type:** Incident
- **Priority:** Medium
- **Urgency / Impact:** Medium / Minor (Localized)
- **Status:** Done
- **Environment:** Simulated Service Desk Scenario

### Issue Reported
A user on a Windows 11 work laptop reported that their device showed connected to the office Wi-Fi, but browsers and Microsoft Teams had no internet access. Colleagues sitting nearby on Floor 2 were unaffected.

### Initial Checks
- Confirmed other users on the same floor and Wi-Fi network were online, isolating the problem to one laptop.

### Troubleshooting Steps (Simulated)
1. Opened Command Prompt and ran `ipconfig /all` to check the IP address, subnet mask, default gateway, and DNS servers.
2. Found an APIPA address (`169.254.x.x`), showing the laptop failed to get a DHCP lease.
3. Ran `ipconfig /release` followed by `ipconfig /renew` to request a fresh IP address.
4. Ran `ipconfig /flushdns` to clear any stale DNS entries.
5. Tested connectivity using `ping 8.8.8.8` and `nslookup google.com`.

### Findings
The laptop had fallen back to a `169.254.x.x` APIPA address because it didn't receive a valid IP lease from DHCP. Renewing the lease fixed both IP routing and DNS resolution.

### Resolution
Refreshed the DHCP lease and flushed the local DNS cache. Verified 0% packet loss on ping and proper DNS lookup, and confirmed with the user that Teams and web browsing were back to normal.

### Customer Reply
> Hi, your laptop wasn't picking up a valid network address from the office Wi-Fi, so I refreshed your network connection and cleared the local DNS cache. Everything is back online now. Let me know if it drops out again today, otherwise I'll close this off.

### What I Learned
- Seeing a `169.254.x.x` (APIPA) address immediately tells you Windows couldn't reach a DHCP server.
- Testing `ping 8.8.8.8` first (raw IP) and `nslookup` second (domain name) helps separate basic network connectivity from DNS problems.

---

## ITSD-3: Outlook Desktop Client Stuck on "Disconnected"

- **Type:** Incident
- **Priority:** Medium
- **Urgency / Impact:** Medium / Minor (Localized)
- **Status:** Done
- **Environment:** Simulated Service Desk Scenario

### Issue Reported
User couldn't send or receive emails in the Outlook desktop app, and the bottom status bar was stuck on "Disconnected". Web browsing and Microsoft Teams were still working properly.

### Initial Checks
- Checked the Microsoft 365 Service Health dashboard to rule out an Exchange Online outage.
- Confirmed other users in the office could send and receive email normally.
- Tested Outlook on the Web (OWA) with the user—mail loaded fine there, confirming the issue was local to the desktop client and giving them an immediate workaround.

### Troubleshooting Steps (Simulated)
1. Checked the Send/Receive tab in Outlook to make sure "Work Offline" wasn't accidentally toggled on.
2. Closed Outlook completely.
3. Opened Windows Credential Manager and cleared cached Microsoft Office / M365 credentials.
4. Reopened Outlook and had the user sign back in and complete MFA.

### Findings
A stale cached authentication token in Windows Credential Manager was stopping the Outlook desktop client from connecting to Exchange Online, even though network connectivity and the user's mailbox were healthy.

### Resolution
Cleared the cached Office credentials in Windows Credential Manager and re-authenticated the user in Outlook. Confirmed the status bar changed to "Connected to Microsoft Exchange" and all pending emails synced.

### Customer Reply
> Hi, your Outlook desktop app had an old saved login token stopping it from syncing with the mail server. I cleared out the cached credentials and reconnected your account, and your emails are coming through normally again. Let me know if anything else pops up!

### What I Learned
- Testing webmail (OWA) early is a fast way to prove whether an email issue is a server/account problem or just a local desktop client problem, while also keeping the user productive.
- Stale tokens in Windows Credential Manager are one of the most common causes of Outlook desktop authentication loops.

---

## ITSD-4: Corporate VPN Disconnecting Every 10 Minutes for Multiple Remote Staff

- **Type:** Incident
- **Priority:** High
- **Urgency / Impact:** High / Significant (Large)
- **Status:** In Progress (Escalated to L2 Network)
- **Environment:** Simulated Service Desk Scenario

### Issue Reported
A remote staff member reported that their corporate VPN disconnects roughly every 10 minutes while working from home. Checking with the team confirmed 3 other remote staff were having the same drop-outs at the same intervals.

### Initial Checks
- Checked how many users were affected—confirmed 4 remote users on different home ISPs were experiencing the exact same 10-minute disconnects.
- Checked whether their home internet was dropping at the same time (local browsing stayed online, isolating the issue to the VPN tunnel).
- Checked the internal IT status page to verify there was no planned firewall or VPN maintenance.

### Troubleshooting Steps (Simulated)
1. Collected exact disconnect timestamps (10:05, 10:15, 10:25 AM) and affected usernames.
2. Gathered each user's public IP address and exported their local VPN client logs.
3. Ran `tracert` toward the corporate VPN gateway endpoint to check for packet drops or routing loops.
4. Packaged all diagnostic findings into the ticket notes and escalated to the L2 Network team.

### Findings
Because multiple users across different ISPs were disconnecting on a strict 10-minute cycle while their local internet stayed stable, the root cause pointed to a server-side VPN gateway or firewall session timeout rather than an individual endpoint problem.

### Escalation & Current Status
Ticket remains open in **In Progress** and has been escalated to the L2 Network team with full timestamps, logs, and `tracert` output for firewall/gateway inspection.

### Customer Reply
> Hi, I've confirmed a few other remote staff are seeing the exact same 10-minute VPN drop-outs, which points to a wider network or VPN gateway issue rather than your laptop. I've gathered the timestamps and connection logs from everyone affected and escalated this as a priority to our Level 2 Network team. I'll send you an update as soon as they have more details or a fix.

### What I Learned
- Always check multi-user impact early—if several people across different networks hit the same failure pattern, stop troubleshooting one laptop and treat it as a higher-priority infrastructure incident.
- A good L2 escalation includes specific timestamps, affected usernames, logs, and `tracert` results so the L2 engineer doesn't have to go back and ask basic questions.

---

## ITSD-5: New Starter Access Request - Finance Shared Mailbox & Teams Channel

- **Type:** Service Request
- **Priority:** Low
- **Urgency / Impact:** Low / Minor (Localized)
- **Status:** Done
- **Environment:** Simulated Service Desk Scenario

### Issue Reported
The Finance Manager submitted an access request for a new Finance team starter to get access to the `finance@company.com` shared mailbox and the Finance Microsoft Teams channel.

### Initial Checks
- Checked that the ticket had written approval from the Finance Manager attached before granting access to departmental resources.
- Verified the user's standard account was already active in Microsoft Entra ID.

### Troubleshooting / Fulfilment Steps (Simulated)
1. Verified line manager approval in line with Role-Based Access Control (RBAC) and Least Privilege policy.
2. Added the new starter's account to the `SG-Finance-Staff` security group in Microsoft Entra ID to grant access to the Finance Teams workspace.
3. Opened the Exchange Admin Center and granted the user **Full Access** and **Send As** permissions on the `finance@company.com` shared mailbox.
4. Confirmed with the user that both the shared mailbox and Teams channel appeared after restarting Outlook.

### Findings
Standard onboarding access request with valid manager approval. Using security groups and shared mailbox delegation kept permissions clean and easy to audit.

### Resolution
Provisioned security group membership and shared mailbox permissions, verified access with the user, and closed the service request.

### Customer Reply
> Hi, welcome to the team! I've set up your access to the Finance shared mailbox and the Finance Teams channel. If the shared mailbox doesn't show up in Outlook straight away, give Outlook a quick restart and it should appear within 15 minutes. Let me know if you need any help getting settled in!

### What I Learned
- Never grant access to shared mailboxes or department channels without documented manager approval first.
- Managing access through security groups (`SG-Finance-Staff`) is much cleaner and safer than assigning one-off permissions directly to individual users.