# Phase 2: Windows & TCP/IP Networking Troubleshooting

Hands-on diagnostic labs executed on Windows 11 covering local TCP/IP triage, DNS failure isolation, Event Viewer log analysis, and Windows service recovery.

## Lab 1: TCP/IP Stack & Layer-by-Layer Connectivity

* **Objective:** Inspect active network adapter settings, validate connectivity from the local TCP/IP stack outward, confirm ARP resolution, and verify a full DHCP lease renewal and DNS cache flush.
* **Commands Used:** `ipconfig /all`, `ping 127.0.0.1 -n 2`, `ping 192.168.42.129 -n 2`, `ping 1.1.1.1 -n 2`, `ping google.com -n 2`, `ipconfig /release`, `ipconfig /renew`, `ipconfig /flushdns`, `arp -a`
* **Diagnostic Findings:**
  * Active interface (`Ethernet 2` - Remote NDIS USB tethering) received a valid DHCP IPv4 address (`192.168.42.162/24`) with gateway, DHCP, and DNS all set to `192.168.42.129`.
  * Bottom-up connectivity checks passed with **0% packet loss** at every layer: loopback (`<1ms`), default gateway (`<1ms`), external IP `1.1.1.1` (48ms avg), and domain resolution for `google.com` (`172.217.25.174`, 209ms avg).
  * `arp -a` confirmed active Layer 2 resolution, mapping gateway `192.168.42.129` dynamically to its MAC address.
* **Verification:** After running `ipconfig /release`, `ipconfig /renew`, and `ipconfig /flushdns`, a follow-up `ipconfig /all` confirmed the DHCP lease timestamp updated from `4:33:39 PM` to `5:19:20 PM` and the DNS resolver cache flushed cleanly.

**Evidence:**
* **Adapter & Renewed DHCP Lease (`ipconfig /all`):**
  ![Adapter Config](./screenshots/01a-ipconfig.png)
* **4-Layer Connectivity Triage (`ping`):**
  ![Ping Triage](./screenshots/01b-ping-tests.png)
* **DHCP Renewal, DNS Flush & ARP Cache (`ipconfig` / `arp -a`):**
  ![DHCP and ARP](./screenshots/01c-dhcp-arp.png)

## Lab 2: DNS Break-and-Fix & Port Verification

* **Symptom:** Web pages and domain pings failed (`Ping request could not find host microsoft.com`) on Windows 11 while raw IP connectivity remained online.
* **Tools & Commands:** `ncpa.cpl`, `ipconfig /flushdns`, `ping 1.1.1.1 -n 2`, `ping microsoft.com -n 2`, `nslookup microsoft.com 8.8.8.8`, `tracert -d -h 10 1.1.1.1`, `Test-NetConnection -ComputerName outlook.office365.com -Port 443`
* **Diagnostic Findings:**
  * `ping 1.1.1.1` succeeded with 0% loss (37 ms avg), ruling out a local NIC, gateway, or ISP routing outage.
  * `ping microsoft.com` failed name resolution under the test static DNS configuration (`192.0.2.1`).
  * Querying Google's resolver directly (`nslookup microsoft.com 8.8.8.8`) returned `150.171.109.26` and `2603:1061:14:12::1`, isolating the fault to the adapter's DNS setting.
* **Resolution:** Reverted IPv4 DNS on `Ethernet 2` to **Obtain DNS server address automatically** via `ncpa.cpl` and flushed the DNS resolver cache.
* **Verification:** `nslookup microsoft.com` resolved normally via DHCP DNS, and `Test-NetConnection -ComputerName outlook.office365.com -Port 443` confirmed HTTPS reachability (`TcpTestSucceeded : True`).

![DNS Break-and-Fix Diagnostics](./screenshots/02-dns-breakfix.png)

## Lab 3: Event Viewer Log Investigation

* **Objective:** Filter Windows System logs for Critical/Error events via PowerShell (`Get-WinEvent`) and identify actionable Event IDs.
* **Commands Used:** `Get-WinEvent -FilterHashtable @{LogName='System'; Level=1,2} -MaxEvents 5 | Format-Table TimeCreated, Id, ProviderName, Message -Wrap`
* **Diagnostic Findings:**
  * **Event ID 3503 (`Microsoft-Windows-DeviceAssociationService`):** Endpoint discovery failure on local device association; typically transient unless peripherals/casting fail.
  * **Event ID 12 (`VBoxNetLwf`):** Internal driver error on `\Device\VBoxNetLwf` (repeated across 21–22 Dec 2026); indicates a VirtualBox network filter issue rather than an ISP/gateway fault.
  * **Event ID 20 (`Microsoft-Windows-WindowsUpdateClient`, `0x80073D02`):** `WhatsAppDesktop` update failed to install—commonly caused by an open/locked app or pending Store state.
* **Resolution / Next Checks:** No immediate system outage; for recurring `0x80073D02`, close the app and retry Windows Update/Store, and for `VBoxNetLwf`, verify VirtualBox adapter bindings if VM networking breaks.

![Event Viewer Filtered Logs](./screenshots/03-event-viewer.png)

## Lab 4: Windows Services Recovery (`Print Spooler`)

* **Symptom:** Simulated print-service outage via stopping `Spooler` (Print Spooler).
* **Commands Used:** `Stop-Service -Name Spooler`, `Start-Service -Name Spooler`, `Get-Service -Name Spooler`, `Get-WinEvent -FilterHashtable @{LogName='System'; ProviderName='Service Control Manager'} -MaxEvents 5`
* **Diagnostic Findings:**
  * Confirmed `Spooler` transitioned from `Stopped` to `Running` after restart.
  * Recent Service Control Manager entries showed `Event ID 7040` (`IsolationSession` startup type toggles between auto and demand start) and `Event ID 7000` (`Windows Camera Frame Server Monitor` start timeout on 21 Dec 2026); the new `Spooler` state-change event did not appear in the top 5 rows.
* **Resolution:** Service restored to `Running`; no further remediation required for `Spooler`. Camera/isolation entries are monitored for recurrence only if symptoms appear.

![Services Recovery](./screenshots/04-services-recovery.png)