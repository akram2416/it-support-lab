<#
.SYNOPSIS
    Runs basic network connectivity checks: gateway, DNS, and internet.
.DESCRIPTION
    Read-only checks to help isolate where connectivity breaks:
    local gateway first, then DNS resolution, then a public host.
.PARAMETER Gateway
    IP address of the local default gateway. Replace the placeholder
    default with your own gateway (see ipconfig) or pass it as a parameter.
.EXAMPLE
    .\Test-NetworkBasics.ps1 -Gateway 192.168.1.1
.NOTES
    Tip: run 'ipconfig /all' to see your IP address, gateway, and DNS servers.
#>
param(
    [string]$Gateway = "192.168.1.1"  # Placeholder - replace with your gateway
)

Write-Host "1. Testing gateway $Gateway ..."
Test-Connection -ComputerName $Gateway -Count 4

Write-Host "2. Testing DNS resolution for example.com ..."
Resolve-DnsName -Name example.com

Write-Host "3. Testing connectivity to example.com ..."
Test-Connection -ComputerName example.com -Count 2

# For a full local IP configuration summary, run:
# ipconfig /all
