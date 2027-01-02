; Script di Inno Setup per creare l'installer di "Gestore File CP"
; Prima di usarlo serve "Gestore File CP.exe" nella cartella dist\ (lo prepara compila.bat)

#define AppName "Gestore File"
#define AppFileName "Gestore File CP"
#define AppVersion "1.1.1"
#define AppPublisher "Peppe CP"
#define AppExe "Gestore File CP.exe"

[Setup]
AppId={{6F1B7C52-3A4D-4E8B-9C21-5D7A0E4B1F93}
AppName={#AppFileName}
AppVersion={#AppVersion}
AppVerName={#AppFileName} {#AppVersion}
AppPublisher={#AppPublisher}
DefaultDirName={autopf}\{#AppFileName}
DefaultGroupName={#AppFileName}
DisableProgramGroupPage=yes
OutputDir=..\dist
OutputBaseFilename=Installa Gestore File CP {#AppVersion}
SetupIconFile=..\assets\icon.ico
UninstallDisplayIcon={app}\{#AppExe}
UninstallDisplayName={#AppFileName}
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
ArchitecturesInstallIn64BitMode=x64compatible
PrivilegesRequired=lowest
PrivilegesRequiredOverridesAllowed=dialog
VersionInfoVersion=1.1.1.0
VersionInfoProductName={#AppFileName}

[Languages]
Name: "italian"; MessagesFile: "compiler:Languages\Italian.isl"
Name: "english"; MessagesFile: "compiler:Default.isl"

[CustomMessages]
italian.DesktopIcon=Crea un'icona sul Desktop
italian.Shortcuts=Collegamenti:
italian.LaunchApp=Avvia Gestore File CP
english.DesktopIcon=Create a Desktop icon
english.Shortcuts=Shortcuts:
english.LaunchApp=Launch Gestore File CP

[Tasks]
Name: "desktopicon"; Description: "{cm:DesktopIcon}"; GroupDescription: "{cm:Shortcuts}"; Flags: unchecked

[Files]
Source: "..\dist\{#AppExe}"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{autoprograms}\{#AppFileName}"; Filename: "{app}\{#AppExe}"
Name: "{autodesktop}\{#AppFileName}"; Filename: "{app}\{#AppExe}"; Tasks: desktopicon

[Run]
Filename: "{app}\{#AppExe}"; Description: "{cm:LaunchApp}"; Flags: nowait postinstall skipifsilent
