<#
.SYNOPSIS
  Lists active Entra ID directory roles and their members.
.NOTES
  Read-only. Needs the Microsoft Graph PowerShell module.
  Scopes: RoleManagement.Read.Directory, User.Read.All
.EXAMPLE
  .\Get-AdminRoleMembers.ps1
#>

# Sign in with read-only access
Connect-MgGraph -Scopes "RoleManagement.Read.Directory","User.Read.All"

# For each active role, output one row per member
Get-MgDirectoryRole | ForEach-Object {
    $role = $_
    Get-MgDirectoryRoleMember -DirectoryRoleId $role.Id -All | ForEach-Object {
        [pscustomobject]@{
            Role   = $role.DisplayName
            Member = $_.AdditionalProperties.displayName
        }
    }
} | Format-Table -AutoSize
