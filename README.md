# Active Directory Homelab

This repository documents the Active Directory lab configuration performed on the `wolfpak.local` domain.

## What is included

- `AD-Setup-Commands.ps1` — PowerShell commands used to create OUs, groups, users, password policy, and exports.

## Summary of work

- Confirmed domain properties with `Get-ADDomain`
- Created organizational units:
  - IT, HR, Finance, Management, Workstations, Servers
  - Communications, SocialMedia, UIUX, ServiceAccounts
- Created security groups for each functional team
- Created user accounts in the IT OU
- Assigned users to groups and promoted `eforte-admin` to Domain Admins
- Exported users and groups to CSV for reporting
- Configured domain password policy
- Verified SMB shares and AD group membership

## Notes

The repository was initially empty except for a placeholder file. It now contains a documented script with the commands used during the AD lab build.

Remote repo: https://github.com/IAMShade-01/Active-Directory-Homelab.git
