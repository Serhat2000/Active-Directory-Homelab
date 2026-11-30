# Active-Directory-Homelab

Det här är en beskrivning på en lab jag utförde med syftet att lära mig microsoft server och active directory.
Detta gjordes med hjälp av VMware där två stycken virtual machines kördes. Första VM användes som 
domain controller (DC01) och körde windows server 2025 medan den andra var en klient (CLIENT01) som körde windows 11.

1. OU (Organizational Units)

![OU sturktur som diagram](/images/OU/OU_structure_diagram.png) 
![OU sturktur i active directory](/images/OU/OU_structure.png)

OU company är indelad i 3 OU som ska representera olika avdelningar (HR,IT och Sales). Här har olika användare skapats där ett av användarkonton är inaktiverat vilket skulle göras ifall någon lämnar företaget. Grupper har också
skapats i en OU som heter "Groups" där de olika användarna finns som medlemmar.
En klient har också registrerats (CLIENT01) till domänen och sitter i en OU som heter workstation.



2. Group policy objects (GPO)

![GPO sturktur som diagram](/images/GPO/GPO_structure_diagram.png)
![GPO sturktur i active directory](/images/GPO/GPO_structure.png)

GPO:n har också skapats med syfte att dela ut regler
och tillgångar till resurser för olika OU. Tillexempel på domän nivå har alla en policy som säger att man får max skriva in fel lösenord 5 gånger innan man blir utlåst i några minuter. Om detta händer måste en administratör låsa upp kontot åt användaren. Alla avdelningar har också tillgång till olika nätverksenheter vilket är en del av NTFS. I workstations OU
finns det också en policy som visar en login banner innan en användare loggar in på datorn. På denna nivå kan man
justera vilka klienter som ska ha en specifik policy istället för specifika OU och grupper. 



3. NTFS (New Technology File System)

![NTFS sturktur som diagram](/images/NTFS/NTFS_network_drives_diagram.png)
![NTFS behörigheter för HR](/images/NTFS/NTFS_HR_permissions.png)
![NTFS drive mapping för HR](/images/NTFS/NTFS_HR_drive_mapping.png)
![NTFS HR användarens tillgång till nätverksenheter](/images/NTFS/NTFS_HR_user_network_drives.png)

NTFS hanterar hur filer, mappar och lagringsutrymmen hanteras, skyddas och delas ut till rätt användare.
I denna homelabb har 3 mappar skapats i DCO1 (Common, Sales och HR). Alla har har tillgång till Common mappen medan Sales och HR till respektive grupp GG_sales och GG_HR. Bilderna visar HR gruppens tillgång till
HR mappen och deras behörighet vilket är modify. För att ge mappen en hårdisksbostav vilket blev H: i detta fall
har en GPO skapats av typen drive mapping. Denna setup ger alla HR gruppmedlemmar tillgång till \\DC01\HR mappen över nätverket via deras H: drive.


4. Skript
Skript har också använts in powershell för att visa att GUI inte måste användas för att tillexempel lägga till användare 
och avaktivera konton i active directory. En fördel med skripts är att de tillåter bulk operationer där man kan tillexemepel lägga till flera användare åt gången med hjälp av en fil med användar info. För enskilda operationer kan GUI vara snabbare för att exekvera operationer.

- [create_user.ps1](/shell_scripts/create_user.ps1)
- [add_user_to_group.ps1](/shell_scripts/add_user_to_group.ps1)
- [disable_account.ps1](/shell_scripts/disable_account.ps1)
- [reset_password.ps1](/shell_scripts/reset_password.ps1)
