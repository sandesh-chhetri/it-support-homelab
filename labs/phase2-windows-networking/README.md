# Phase 2: Windows & Networking Troubleshooting

Ran these checks on my Windows 11 machine to practise L1/L2-style triage without spinning up VMs: TCP/IP and DHCP checks, DNS fault isolation, Event Viewer filtering, and service recovery.

## Lab 1: TCP/IP, DHCP & Layer-by-Layer Ping

Checked the active adapter (`Ethernet 2` over USB tethering), walked connectivity from loopback out to DNS, renewed the DHCP lease, and checked ARP.

- **Commands:** `ipconfig /all`, `ping 127.0.0.1 -n 2`, `ping 192.168.42.129 -n 2`, `ping 1.1.1.1 -n 2`, `ping google.com -n 2`, `ipconfig /release`, `ipconfig /renew`, `ipconfig /flushdns`, `arp -a`
- **What I saw:** `Ethernet 2` got `192.168.42.162/24` with gateway/DHCP/DNS at `192.168.42.129`. All four ping layers had 0% loss (`<1ms` local, `48ms` avg to `1.1.1.1`, `209ms` avg to `google.com`), and `arp -a` showed the gateway dynamically mapped. Re-running `ipconfig /all` confirmed the lease moved from `4:33:39 PM` to `5:19:20 PM`.

- Adapter & renewed lease: ![Adapter Config](./screenshots/01a-ipconfig.png)
- 4-layer ping checks: ![Ping Triage](./screenshots/01b-ping-tests.png)
- Lease renewal, DNS flush & ARP: ![DHCP and ARP](./screenshots/01c-dhcp-arp.png)

## Lab 2: DNS Break-and-Fix & Reachability

Pointed `Ethernet 2` DNS at `192.0.2.1` to simulate a bad resolver, then isolated it from a real routing outage.

- **Commands:** `ncpa.cpl`, `ipconfig /flushdns`, `ping 1.1.1.1 -n 2`, `ping microsoft.com -n 2`, `nslookup microsoft.com 8.8.8.8`, `tracert -d -h 10 1.1.1.1`, `Test-NetConnection -ComputerName outlook.office365.com -Port 443`
- **What I saw:** `1.1.1.1` still replied (37 ms avg), so the link was up, while `ping microsoft.com` failed. Querying `8.8.8.8` directly resolved `microsoft.com` (`150.171.109.26` / `2603:1061:14:12::1`), pointing straight at the adapter DNS setting.
- **Fix:** Switched `Ethernet 2` back to automatic DNS, flushed the cache, and verified `outlook.office365.com:443` returned `TcpTestSucceeded : True`.

![DNS Break-and-Fix Diagnostics](./screenshots/02-dns-breakfix.png)

## Lab 3: Event Viewer & System Errors

Pulled recent Critical/Error entries from the System log with `Get-WinEvent` to see what actually shows up on a daily machine.

- **Command:** `Get-WinEvent -FilterHashtable @{LogName='System'; Level=1,2} -MaxEvents 5 | Format-Table TimeCreated, Id, ProviderName, Message -Wrap`
- **What I saw:**
  - `3503` (`DeviceAssociationService`): endpoint discovery hiccup; harmless unless devices/casting fail.
  - `12` (`VBoxNetLwf`): repeated VirtualBox network filter driver errors across 21–22 Dec (worth checking adapter bindings if VM networking acts up).
  - `20` (`WindowsUpdateClient`, `0x80073D02`): `WhatsAppDesktop` install failure, usually an open/locked app or pending Store state.

![Event Viewer Filtered Logs](./screenshots/03-event-viewer.png)

## Lab 4: Service Recovery (`Print Spooler`)

Stopped `Spooler` to mimic a stuck print service, brought it back, and checked Service Control Manager logs.

- **Commands:** `Stop-Service -Name Spooler`, `Start-Service -Name Spooler`, `Get-Service -Name Spooler`, `Get-WinEvent -FilterHashtable @{LogName='System'; ProviderName='Service Control Manager'} -MaxEvents 5`
- **What I saw:** `Spooler` moved cleanly from `Stopped` back to `Running`. The last 5 SCM entries showed `7040` (`IsolationSession` start-type toggles) and a `7000` timeout on `Windows Camera Frame Server Monitor` from 21 Dec—the new `Spooler` event wasn't in the top 5 rows.

![Services Recovery](./screenshots/04-services-recovery.png)