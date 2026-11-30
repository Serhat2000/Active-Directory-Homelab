New-ADUser -Name "Lisa Ek" -GivenName Lisa -Surname Ek `
  -SamAccountName lisa.ek -UserPrincipalName lisa.ek@corp.internal `
  -Path "OU=HR,OU=Company,DC=corp,DC=internal" `
  -AccountPassword (Read-Host -AsSecureString "Password") `
  -ChangePasswordAtLogon $true -Enabled $true