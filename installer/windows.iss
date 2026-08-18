; Inno Setup script for building the Windows installer for Gdirsync.
;
; Prerequisites:
;   1. Install Inno Setup (https://jrsoftware.org/isinfo.php).
;   2. Build the PyInstaller output first (usually dist/).
;   3. If your PyInstaller build creates a one-file executable, keep the
;      [Files] entry for dist\Gdirsync.exe.
;      If your PyInstaller build creates a one-folder executable, use the
;      commented dist\Gdirsync\* entry instead.
;
; Compile with:
;   iscc installer\windows.iss
;
#define MyAppName "Gdirsync"
#define MyAppVersion "0.1.0"
#define MyAppPublisher "Christopher Beard"
#define MyAppURL "https://github.com/chrisbeardy/Gdirsync"
#define MyAppExeName "Gdirsync.exe"
#define BuildDir "dist"

[Setup]
AppId={{8F1D5C6E-3B2A-4D4E-9C1B-5A6E7F8D9C0B}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppPublisher={#MyAppPublisher}
AppPublisherURL={#MyAppURL}
AppSupportURL={#MyAppURL}
AppUpdatesURL={#MyAppURL}
DefaultDirName={commoncf}\{#MyAppName}
DefaultGroupName={#MyAppName}
OutputDir=Output
OutputBaseFilename=Gdirsync-Setup-{#MyAppVersion}
SetupLogging=yes
UninstallDisplayIcon={app}\{#MyAppExeName}
UninstallDisplayName={#MyAppName}
Compression=lzma
SolidCompression=yes

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"

[Files]
; One-file PyInstaller output.
Source: "{#BuildDir}\{#MyAppExeName}"; DestDir: "{app}"; Flags: ignoreversion
; One-folder PyInstaller output.
; Source: "{#BuildDir}\Gdirsync\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"
Name: "{group}\{cm:UninstallProgram,{#MyAppName}}"; Filename: "{uninstallexe}"
Name: "{autodesktop}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"; Tasks: desktopicon

[Run]
Filename: "{app}\{#MyAppExeName}"; Description: "Launch {#MyAppName}"; Flags: nowait postinstall skipifsilent
