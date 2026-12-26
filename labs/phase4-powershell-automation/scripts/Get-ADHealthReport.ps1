<#
.SYNOPSIS
    Generates a CSV audit report of locked-out, disabled, and inactive AD accounts.
.DESCRIPTION
    Queries Active Directory under corp.level for accounts that are currently locked out,
    disabled, or haven't signed in for more than 90 days (or never signed in), prints a
    quick summary to the console, and exports the results to ad-audit-report.csv.
.NOTES
    Lab: Phase 4 - PowerShell Automation
    Domain: corp.level (DC01.CORP.LEVEL)
#>

# --- Configuration ---
$SearchBase = "OU=Departments,DC=corp,DC=level"
$ReportPath = "C:\LabScripts\ad-audit-report.csv"
$InactiveDays = 90
$CutoffDate = (Get-Date).AddDays(-$InactiveDays)

# --- Query Users ---
# Pull relevant identity and sign-in attributes once to avoid extra DC queries
$Users = Get-ADUser -Filter * -SearchBase $SearchBase -Properties Enabled, LockedOut, LastLogonDate, PasswordLastSet, Department

# Filter accounts that need review
$AuditResults = foreach ($User in $Users) {
    $Flags = @()

    if ($User.LockedOut) { $Flags += "Locked Out" }
    if (-not $User.Enabled) { $Flags += "Disabled" }
    if (-not $User.LastLogonDate) {
        $Flags += "Never Logged On"
    } elseif ($User.LastLogonDate -lt $CutoffDate) {
        $Flags += "Inactive ($InactiveDays+ days)"
    }

    # Include all users in the report with a clear Status note
    [PSCustomObject]@{
        Name           = $User.Name
        SamAccountName = $User.SamAccountName
        Department     = $User.Department
        Enabled        = $User.Enabled
        LockedOut      = $User.LockedOut
        LastLogonDate  = if ($User.LastLogonDate) { $User.LastLogonDate } else { "Never" }
        Status         = if ($Flags.Count -gt 0) { $Flags -join "; " } else { "Healthy" }
    }
}

# --- Export & Display Summary ---
$AuditResults | Export-Csv -Path $ReportPath -NoTypeInformation
Write-Host "AD Health Report saved to: $ReportPath" -ForegroundColor Green
$AuditResults | Format-Table -AutoSize