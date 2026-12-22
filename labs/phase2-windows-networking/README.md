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
