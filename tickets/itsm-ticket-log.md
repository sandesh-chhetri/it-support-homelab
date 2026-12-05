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