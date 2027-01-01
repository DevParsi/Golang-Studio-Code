; GSCode Windows installer (Inno Setup 6)
; Copyright © Argneshin · Just DevParsi & Coffee
; Website: https://argneshin.ir
;
; Build on Windows:
;   & "C:\Program Files (x86)\Inno Setup 6\ISCC.exe" windows\setup-gscode.iss
; Or run: powershell -File windows\build-installer.ps1
;
; Run scripts/generate-icons.sh (or scripts\generate-icons.ps1 on Windows) first,
; so that assets\gscode\icons\gscode.ico and the PNG icons exist.

#define GscodeVersion "0.1.1"
#define GscodeRepo "https://github.com/DevParsi/Golang-Studio-Code"
#define GscodeSite "https://argneshin.ir"

; Accept a native Windows build (target\release) or a cross-compiled build.
#if FileExists(AddBackslash(SourcePath) + "..\target\release\gscode.exe")
  #define GscodeExe "..\target\release\gscode.exe"
#elif FileExists(AddBackslash(SourcePath) + "..\target\x86_64-pc-windows-gnu\release\gscode.exe")
  #define GscodeExe "..\target\x86_64-pc-windows-gnu\release\gscode.exe"
#else
  #error gscode.exe was not found. Build it first: cargo build --release --package gscode
#endif

[Setup]
; Stable application ID. Keep this value the same for all future GSCode versions.
AppId={{GSCode-Argneshin-Golang-Studio-Code}
AppName=Golang Studio Code
AppVersion={#GscodeVersion}
AppVerName=Golang Studio Code {#GscodeVersion}
AppPublisher=Argneshin
AppPublisherURL={#GscodeSite}
AppSupportURL={#GscodeSite}
AppUpdatesURL={#GscodeRepo}/releases
DefaultDirName={autopf}\Golang Studio Code
DefaultGroupName=Golang Studio Code
DisableProgramGroupPage=yes
LicenseFile=..\LICENSE
OutputDir=..\target\release\windows-installer
OutputBaseFilename=setup-gscode-{#GscodeVersion}
; Use the generated installer icon when it exists.
#if FileExists(AddBackslash(SourcePath) + "..\assets\gscode\icons\gscode.ico")
SetupIconFile=..\assets\gscode\icons\gscode.ico
#endif
Compression=lzma2/ultra64
SolidCompression=yes
WizardStyle=modern
ArchitecturesInstallIn64BitMode=x64compatible
ArchitecturesAllowed=x64compatible
UninstallDisplayIcon={app}\gscode.exe
UninstallDisplayName=Golang Studio Code
PrivilegesRequired=lowest
PrivilegesRequiredOverridesAllowed=dialog
CloseApplications=yes
RestartApplications=no
DisableWelcomePage=no

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Additional shortcuts:"; Flags: unchecked
Name: "addtopath"; Description: "Add GSCode to the user PATH"; GroupDescription: "Other options:"; Flags: unchecked
Name: "fileassoc"; Description: "Associate .go files with GSCode (may replace the current .go handler)"; GroupDescription: "Other options:"; Flags: unchecked
Name: "contextmenu"; Description: "Add ""Open with GSCode"" to the Explorer context menu"; GroupDescription: "Other options:"

[Files]
Source: "{#GscodeExe}"; DestDir: "{app}"; DestName: "gscode.exe"; Flags: ignoreversion
Source: "..\assets\gscode\icons\*.png"; DestDir: "{app}\icons"; Flags: ignoreversion skipifsourcedoesntexist
Source: "..\assets\gscode\icons\gscode.ico"; DestDir: "{app}\icons"; Flags: ignoreversion skipifsourcedoesntexist
Source: "..\README.md"; DestDir: "{app}"; DestName: "README.md"; Flags: ignoreversion skipifsourcedoesntexist
Source: "..\LICENSE"; DestDir: "{app}"; DestName: "LICENSE"; Flags: ignoreversion

[Icons]
Name: "{autoprograms}\Golang Studio Code"; Filename: "{app}\gscode.exe"; WorkingDir: "{app}"; Comment: "Native IDE for Go"
Name: "{autoprograms}\Uninstall Golang Studio Code"; Filename: "{uninstallexe}"
Name: "{autodesktop}\Golang Studio Code"; Filename: "{app}\gscode.exe"; WorkingDir: "{app}"; Tasks: desktopicon
Name: "{autodesktop}\Argneshin Website"; Filename: "{#GscodeSite}"; Tasks: desktopicon

[Registry]
; Add/Remove Programs entries are written by Inno Setup automatically.

; Optional: add {app} to the user PATH.
Root: HKCU; Subkey: "Environment"; ValueType: expandsz; ValueName: "Path"; ValueData: "{olddata};{app}"; Tasks: addtopath; Check: NeedsAddPath(ExpandConstant('{app}'))

; Optional: associate .go files with GSCode.
Root: HKCU; Subkey: "Software\Classes\.go"; ValueType: string; ValueName: ""; ValueData: "GSCode.go"; Flags: uninsdeletevalue; Tasks: fileassoc
Root: HKCU; Subkey: "Software\Classes\GSCode.go"; ValueType: string; ValueName: ""; ValueData: "Go Source File"; Flags: uninsdeletekey; Tasks: fileassoc
Root: HKCU; Subkey: "Software\Classes\GSCode.go\DefaultIcon"; ValueType: string; ValueName: ""; ValueData: "{app}\icons\gscode.ico"; Tasks: fileassoc
Root: HKCU; Subkey: "Software\Classes\GSCode.go\shell\open\command"; ValueType: string; ValueName: ""; ValueData: """{app}\gscode.exe"" ""%1"""; Tasks: fileassoc

; "Open with GSCode" in the Explorer context menu for every file.
Root: HKCU; Subkey: "Software\Classes\*\shell\Open with GSCode"; ValueType: string; ValueName: ""; ValueData: "Open with GSCode"; Flags: uninsdeletekey; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\*\shell\Open with GSCode"; ValueType: string; ValueName: "Icon"; ValueData: "{app}\icons\gscode.ico"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\*\shell\Open with GSCode\command"; ValueType: string; ValueName: ""; ValueData: """{app}\gscode.exe"" ""%1"""; Tasks: contextmenu

; "Open with GSCode" for folders.
Root: HKCU; Subkey: "Software\Classes\Directory\shell\Open with GSCode"; ValueType: string; ValueName: ""; ValueData: "Open with GSCode"; Flags: uninsdeletekey; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\Directory\shell\Open with GSCode"; ValueType: string; ValueName: "Icon"; ValueData: "{app}\icons\gscode.ico"; Tasks: contextmenu
Root: HKCU; Subkey: "Software\Classes\Directory\shell\Open with GSCode\command"; ValueType: string; ValueName: ""; ValueData: """{app}\gscode.exe"" ""%1"""; Tasks: contextmenu

[Run]
Filename: "{app}\gscode.exe"; Description: "Launch Golang Studio Code"; Flags: nowait postinstall skipifsilent
Filename: "{#GscodeSite}"; Description: "Open the Argneshin website"; Flags: shellexec nowait postinstall skipifsilent unchecked

[UninstallDelete]
; Only generated files inside the install folder are removed here.
; User settings in %APPDATA%\GSCode are handled by the [Code] section below.
Type: filesandordirs; Name: "{app}\icons"

[Code]
function NeedsAddPath(Param: string): boolean;
var
  OrigPath: string;
begin
  if not RegQueryStringValue(HKCU, 'Environment', 'Path', OrigPath) then
  begin
    Result := true;
    exit;
  end;
  Result := Pos(';' + Uppercase(Param) + ';', ';' + Uppercase(OrigPath) + ';') = 0;
end;

procedure CurUninstallStepChanged(CurUninstallStep: TUninstallStep);
var
  SettingsDir: string;
begin
  if CurUninstallStep = usPostUninstall then
  begin
    SettingsDir := ExpandConstant('{userappdata}\GSCode');
    if DirExists(SettingsDir) then
    begin
      if MsgBox('Keep your GSCode settings and extensions?' + #13#10 +
                SettingsDir + #13#10#13#10 +
                'Choose No to delete them. This cannot be undone.',
                mbConfirmation, MB_YESNO or MB_DEFBUTTON1) = IDNO then
      begin
        DelTree(SettingsDir, True, True, True);
      end;
    end;
  end;
end;
