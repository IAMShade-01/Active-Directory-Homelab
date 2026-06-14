# Active Directory lab setup commands for wolfpak.local

# Confirm domain properties
Get-ADDomain

# Create organizational units
New-ADOrganizationalUnit -Name "IT" -Path "DC=wolfpak,DC=local"
New-ADOrganizationalUnit -Name "HR" -Path "DC=wolfpak,DC=local"
New-ADOrganizationalUnit -Name "Finance" -Path "DC=wolfpak,DC=local"
New-ADOrganizationalUnit -Name "Management" -Path "DC=wolfpak,DC=local"
New-ADOrganizationalUnit -Name "Workstations" -Path "DC=wolfpak,DC=local"
New-ADOrganizationalUnit -Name "Servers" -Path "DC=wolfpak,DC=local"
New-ADOrganizationalUnit -Name "Communications" -Path "DC=wolfpak,DC=local"
New-ADOrganizationalUnit -Name "SocialMedia" -Path "DC=wolfpak,DC=local"
New-ADOrganizationalUnit -Name "UIUX" -Path "DC=wolfpak,DC=local"
New-ADOrganizationalUnit -Name "ServiceAccounts" -Path "DC=wolfpak,DC=local"

# Create security groups
New-ADGroup -Name "IT-Team" -GroupScope Global -GroupCategory Security -Path "OU=IT,DC=wolfpak,DC=local"
New-ADGroup -Name "HR-Team" -GroupScope Global -GroupCategory Security -Path "OU=HR,DC=wolfpak,DC=local"
New-ADGroup -Name "Finance-Team" -GroupScope Global -GroupCategory Security -Path "OU=Finance,DC=wolfpak,DC=local"
New-ADGroup -Name "Management-Team" -GroupScope Global -GroupCategory Security -Path "OU=Management,DC=wolfpak,DC=local"
New-ADGroup -Name "Communications-Team" -GroupScope Global -GroupCategory Security -Path "OU=Communications,DC=wolfpak,DC=local"
New-ADGroup -Name "SocialMedia-Team" -GroupScope Global -GroupCategory Security -Path "OU=SocialMedia,DC=wolfpak,DC=local"
New-ADGroup -Name "UIUX-Team" -GroupScope Global -GroupCategory Security -Path "OU=UIUX,DC=wolfpak,DC=local"
New-ADGroup -Name "WolfPak-Admins" -GroupScope Global -GroupCategory Security -Path "OU=IT,DC=wolfpak,DC=local"
New-ADGroup -Name "HelpDesk" -GroupScope Global -GroupCategory Security -Path "OU=IT,DC=wolfpak,DC=local"
New-ADGroup -Name "Developers" -GroupScope Global -GroupCategory Security -Path "OU=IT,DC=wolfpak,DC=local"
New-ADGroup -Name "CyberSecurity" -GroupScope Global -GroupCategory Security -Path "OU=IT,DC=wolfpak,DC=local"

# Define a secure password for new users (replace before production use)
$Password = ConvertTo-SecureString "WolfPak123!" -AsPlainText -Force

# Create users in IT OU
$Users = @("Cortez", "Shae", "Anjaney", "Kayla", "Sanskriti", "Tae", "Warren", "Dimpal", "Martell")
foreach ($User in $Users) {
    $Sam = $User.ToLower()
    New-ADUser -Name $User -GivenName $User -SamAccountName $Sam -UserPrincipalName "$Sam@wolfpak.local" -Path "OU=IT,DC=wolfpak,DC=local" -AccountPassword $Password -Enabled $true
}

# Create the domain admin user
New-ADUser -Name "Elijah Admin" -GivenName "Elijah" -Surname "Admin" -SamAccountName "eforte-admin" -UserPrincipalName "eforte-admin@wolfpak.local" -Path "OU=IT,DC=wolfpak,DC=local" -AccountPassword $Password -Enabled $true

# Add users to groups
Add-ADGroupMember "IT-Team" cortez, anjaney, sanskriti, dimpal
Add-ADGroupMember "Communications-Team" shae
Add-ADGroupMember "Finance-Team" tae
Add-ADGroupMember "SocialMedia-Team" kayla
Add-ADGroupMember "UIUX-Team" martell
Add-ADGroupMember "Management-Team" warren
Add-ADGroupMember "Developers" cortez, dimpal, sanskriti
Add-ADGroupMember "CyberSecurity" eforte-admin, anjaney

# Promote the admin account
Add-ADGroupMember "Domain Admins" eforte-admin
Add-ADGroupMember "WolfPak-Admins" eforte-admin

# Configure domain password policy
Set-ADDefaultDomainPasswordPolicy -Identity wolfpak.local -MinPasswordLength 12 -MaxPasswordAge 90.00:00:00 -LockoutThreshold 5 -LockoutDuration 00:15:00 -LockoutObservationWindow 00:15:00

# Export current users and groups for documentation
Get-ADUser -Filter * | Select Name,SamAccountName | Export-Csv C:\Users.csv -NoTypeInformation
Get-ADGroup -Filter * | Select Name | Export-Csv C:\Groups.csv -NoTypeInformation

# Verify configuration
Get-ADDomain
Get-ADUser -Filter * | Select Name
Get-ADGroup -Filter * | Select Name
Get-ADOrganizationalUnit -Filter * | Select Name
Get-ADGroupMember "IT-Team"
Get-ADGroupMember "Finance-Team"
Get-ADGroupMember "Communications-Team"
Get-ADGroupMember "SocialMedia-Team"
Get-ADGroupMember "Domain Admins"
Get-SmbShare
