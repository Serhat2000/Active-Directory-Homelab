Set-ADAccountPassword -Identity anna.svensson -Reset `
  -NewPassword (Read-Host -AsSecureString "New password")