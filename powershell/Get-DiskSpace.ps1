<#
.SYNOPSIS
    Shows free disk space for local fixed drives.
.DESCRIPTION
    Read-only check. Lists each fixed drive with total size, free space in GB,
    and free-space percentage. Useful as a first step in disk-space troubleshooting.
.EXAMPLE
    .\Get-DiskSpace.ps1
#>

# Query local fixed disks (DriveType 3) and format sizes in GB.
Get-CimInstance Win32_LogicalDisk -Filter "DriveType=3" |
    Select-Object DeviceID,
        @{ Name = 'SizeGB'; Expression = { [math]::Round($_.Size / 1GB, 2) } },
        @{ Name = 'FreeGB'; Expression = { [math]::Round($_.FreeSpace / 1GB, 2) } },
        @{ Name = 'FreePercent'; Expression = { if ($_.Size) { [math]::Round(($_.FreeSpace / $_.Size) * 100, 1) } } }

# Alternative quick view using PowerShell drives:
# Get-PSDrive -PSProvider FileSystem
