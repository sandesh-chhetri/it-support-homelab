<#
.SYNOPSIS
    Bulk creates Active Directory users from a CSV file.
.DESCRIPTION
    Imports user details from users.csv, places each user into their department OU
    under corp.level, enforces a password change at first logon, and skips accounts
    that already exist.
.NOTES
    Lab: Phase 4 - PowerShell Automation
    Domain: corp.level (DC01.CORP.LEVEL)
#>

# --- Configuration ---
$CsvPath = "C:\LabScripts\users.csv"
$Users = Import-Csv -Path $CsvPath

# Temporary onboarding password (users must change this at first sign-in)
$TempPassword = ConvertTo-SecureString "Welcome2026!" -AsPlainText -Force

# --- Create Users ---
foreach ($User in $Users) {
    $FullName = "$($User.FirstName) $($User.LastName)"
    $OUPath = "OU=$($User.Department),OU=Departments,DC=corp,DC=level"

    # Skip if the SamAccountName already exists to avoid duplicate-account errors
    if (-not (Get-ADUser -Filter "SamAccountName -eq '$($User.SamAccountName)'")) {
        New-ADUser `
            -Name $FullName `
            -GivenName $User.FirstName `
            -Surname $User.LastName `
            -SamAccountName $User.SamAccountName `
            -UserPrincipalName "$($User.SamAccountName)@corp.level" `
            -Title $User.Title `
            -Department $User.Department `
            -Path $OUPath `
            -AccountPassword $TempPassword `
            -ChangePasswordAtLogon $true `
            -Enabled $true

        Write-Host "Created user: $FullName ($($User.SamAccountName)) in $($User.Department)" -ForegroundColor Green
    } else {
        Write-Host "Skipped (already exists): $($User.SamAccountName)" -ForegroundColor Yellow
    }
}