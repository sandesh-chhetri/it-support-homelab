<#
.SYNOPSIS
    Displays a quick system health snapshot for a Windows Server or Domain Controller.
.DESCRIPTION
    Collects hostname, OS version, uptime, RAM usage, C: drive free space, and the
    status of key Active Directory and print services (ADWS, DNS, NTDS, Spooler)
    for fast L1 troubleshooting.
.NOTES
    Lab: Phase 4 - PowerShell Automation
    Host: DC01.CORP.LEVEL
#>

# --- Gather System Info ---
$OS = Get-CimInstance -ClassName Win32_OperatingSystem
$Disk = Get-CimInstance -ClassName Win32_LogicalDisk -Filter "DeviceID='C:'"

# Calculate uptime, RAM, and disk metrics
$Uptime = (Get-Date) - $OS.LastBootUpTime
$TotalRAM = [math]::Round($OS.TotalVisibleMemorySize / 1MB, 2)
$FreeRAM = [math]::Round($OS.FreePhysicalMemory / 1MB, 2)
$UsedRAM = [math]::Round($TotalRAM - $FreeRAM, 2)
$FreeDiskGB = [math]::Round($Disk.FreeSpace / 1GB, 2)
$TotalDiskGB = [math]::Round($Disk.Size / 1GB, 2)

# --- Display System Summary ---
Write-Host "`n=== System Health Snapshot ===" -ForegroundColor Cyan
[PSCustomObject]@{
    Hostname    = $env:COMPUTERNAME
    OS          = $OS.Caption
    Uptime      = "$($Uptime.Days)d $($Uptime.Hours)h $($Uptime.Minutes)m"
    RAM_Used    = "$UsedRAM GB / $TotalRAM GB"
    Disk_C_Free = "$FreeDiskGB GB / $TotalDiskGB GB"
} | Format-List

# --- Check Key Services ---
Write-Host "=== Key Services Status ===" -ForegroundColor Cyan
$TargetServices = @("ADWS", "DNS", "NTDS", "Spooler")

Get-Service -Name $TargetServices -ErrorAction SilentlyContinue |
    Select-Object Name, DisplayName, Status |
    Format-Table -AutoSize