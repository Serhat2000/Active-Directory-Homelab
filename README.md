# Active-Directory-Homelab

Det här är en beskrivning på en lab jag utförde med syftet att lära mig Microsoft Server och Active Directory. Detta gjordes med hjälp av VMware där två stycken virtual machines kördes. Första VM användes som domain controller (DC01) och körde Windows Server 2025 medan den andra var en klient (CLIENT01) som körde Windows 11. Under denna lab lärde jag mig koncept som GPO (Group policy objects), NTFS (New Technology File System), DHCP (Dynamic Host Configuration Protocol). Vanliga IT support ärenden som återställning av lösenord, felsökning och tilldelning av resurser har också utförts.

![VM struktur som diagram](/images/VMware/VMware_structure_diagram.png)


## OU (Organizational Units)

![OU struktur som diagram](/images/OU/OU_structure_diagram.png)
![OU struktur i Active Directory](/images/OU/OU_structure.png)

OU company är indelad i 3 OU som ska representera olika avdelningar (HR, IT och Sales). Här har olika användare skapats där ett av användarkontona är inaktiverat vilket skulle göras ifall någon lämnar företaget. Grupper har också skapats i en OU som heter "Groups" där de olika användarna finns som medlemmar. En klient har också registrerats (CLIENT01) till domänen och sitter i en OU som heter workstations.


## Group policy objects (GPO)

![GPO struktur som diagram](/images/GPO/GPO_structure_diagram.png)
![GPO struktur i Active Directory](/images/GPO/GPO_structure.png)

GPO:n har också skapats med syfte att dela ut regler och tillgångar till resurser för olika OU. Till exempel på domännivå har alla en policy som säger att man får max skriva in fel lösenord 5 gånger innan man blir utlåst i några minuter. Om detta händer måste en administratör låsa upp kontot åt användaren. Alla avdelningar har också tillgång till olika nätverksenheter vilket är en del av NTFS. I workstations OU finns det också en policy som visar en login banner innan en användare loggar in på datorn. På denna nivå kan man justera vilka klienter som ska ha en specifik policy istället för specifika OU och grupper.


## NTFS (New Technology File System)

![NTFS struktur som diagram](/images/NTFS/NTFS_network_drives_diagram.png)
![NTFS behörigheter för HR](/images/NTFS/NTFS_HR_permissions.png)
![NTFS drive mapping för HR](/images/NTFS/NTFS_HR_drive_mapping.png)
![NTFS HR användarens tillgång till nätverksenheter](/images/NTFS/NTFS_HR_user_network_drives.png)

NTFS hanterar hur filer, mappar och lagringsutrymmen hanteras, skyddas och delas ut till rätt användare. I denna homelabb har 3 mappar skapats i DC01 (Common, Sales och HR). Alla har tillgång till Common mappen medan Sales och HR till respektive grupp GG_sales och GG_HR. Bilderna visar HR gruppens tillgång till HR mappen och deras behörighet vilket är modify. För att ge mappen en hårddiskbokstav vilket blev H: i detta fall har en GPO skapats av typen drive mapping. Denna setup ger alla HR gruppmedlemmar tillgång till \\DC01\HR mappen över nätverket via deras H: drive.


## DHCP (Dynamic Host Configuration Protocol)

![DHCP struktur som diagram](/images/DHCP/DHCP_structure_diagram.png)

DHCP används för att automatiskt dela ut ip adresser till enheter som ansluts till nätverket. I denna homelab är 192.168.134.100 - 192.168.134.200 intervallet av tillgängliga adresser som har konfigurerats för tilldelning. Detta är mycket effektivare än att manuellt ändra varje dators ip adress så att den pekar mot domain controllern. Adressen 192.168.134.101 har reserverats till CLIENT01 för att visa att ip adresser kan reserveras till specifika enheter. Ingen annan enhet kan få den adressen.

När en användare kör ipconfig /all i konsolen ser man att DHCP är tillgängligt.

![DHCP ipconfig all](/images/DHCP/DHCP_ipconfig_all.png)


## Skript

Skript har också använts i PowerShell för att visa att GUI inte måste användas för att till exempel lägga till användare och avaktivera konton i Active Directory. En fördel med skript är att de tillåter bulkoperationer där man kan till exempel lägga till flera användare åt gången med hjälp av en fil med användarinfo. För enskilda operationer kan dock GUI vara snabbare för att exekvera operationer.

- [create_user.ps1](/shell_scripts/create_user.ps1)
- [add_user_to_group.ps1](/shell_scripts/add_user_to_group.ps1)
- [disable_account.ps1](/shell_scripts/disable_account.ps1)
- [reset_password.ps1](/shell_scripts/reset_password.ps1)


## Rapporter

Syftet med dessa rapporter är att visa att konfigurationen faktiskt fanns i denna Active Directory labb. Dessa rapporter har genererats med hjälp av PowerShell skript.

- [GPO rapport](/reports/GPO_report.html) – alla grupprinciper och deras inställningar (ladda ner och öppna i webbläsaren)
- [OU struktur](/reports/OU_structure.csv) – OU struktur som har exporterats med PowerShell
- [användare](/reports/users.csv) – Lista av användare som har exporterats med PowerShell