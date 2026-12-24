<#
.SYNOPSIS
    Restarts the Windows Print Spooler service and verifies it is running.
.DESCRIPTION
    Standard help-desk step for stuck print jobs or a printer that stops responding.
    Checks the service status before and after the restart.
.NOTES
    Run PowerShell as Administrator. Restarting the spooler can interrupt
    print jobs that are currently printing.
.EXAMPLE
    .\Restart-PrintSpooler.ps1
#>

# Check the current status of the Print Spooler service.
$service = Get-Service -Name Spooler
Write-Host "Print Spooler status before restart: $($service.Status)"

# Restart the service (requires an elevated PowerShell session).
Restart-Service -Name Spooler -Force

# Give the service a moment to start, then verify it is running.
Start-Sleep -Seconds 2
$service = Get-Service -Name Spooler
Write-Host "Print Spooler status after restart: $($service.Status)"
