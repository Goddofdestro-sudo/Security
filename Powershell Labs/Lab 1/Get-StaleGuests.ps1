<#
.SYNOPSIS
  Lists guest accounts that have not accepted their invitation after a set number of days.
.NOTES
  Read-only. Needs the Microsoft Graph PowerShell module and User.Read.All.
.EXAMPLE
  .\Get-StaleGuests.ps1 -Days 90
#>
param([int]$Days = 90)

# Sign in with read-only access to users
Connect-MgGraph -Scopes "User.Read.All"

# Invitations created before this date count as stale
$cutoff = (Get-Date).ToUniversalTime().AddDays(-$Days)

# Get guests, keep old pending invitations, show the useful columns
Get-MgUser -Filter "userType eq 'Guest'" -All -Property DisplayName,CreatedDateTime,ExternalUserState |
    Where-Object { $_.ExternalUserState -eq "PendingAcceptance" -and $_.CreatedDateTime -lt $cutoff } |
    Select-Object DisplayName, CreatedDateTime, ExternalUserState
