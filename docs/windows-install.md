# Windows Installation

Golang Studio Code (GSCode) for Windows comes as a single installer:
`setup-gscode-0.1.0.exe`.

## Install

1. Download `setup-gscode-0.1.0.exe` from the GitHub release page:
   <https://github.com/DevParsi/Golang-Studio-Code/releases/tag/v0.1.0>
   (or from <https://argneshin.ir> when hosted there).
2. Run the installer. Windows may show a SmartScreen warning because the
   installer is not code-signed yet. Choose **More info → Run anyway**.
3. Choose the install folder. The default is
   `%LOCALAPPDATA%\Programs\Golang Studio Code` for a per-user install.
4. Optional tasks:
   - Create a desktop shortcut
   - Add GSCode to the user PATH (enables `gscode` in a terminal)
   - Associate `.go` files with GSCode (replaces the current `.go` handler)
   - Add "Open with GSCode" to the Explorer context menu (on by default)
5. On the last page, you can launch GSCode or open <https://argneshin.ir>.

## What the installer does

- Copies `gscode.exe` to `{app}\gscode.exe`
- Copies the PNG icons and `gscode.ico` to `{app}\icons`
- Adds Start Menu shortcuts and, if selected, a desktop shortcut
- Registers the app in Windows Settings → Apps (Add/Remove Programs)
- Writes the optional PATH, `.go` association, and context menu entries under
  `HKCU` (current user only)

## Uninstall

Use Windows Settings → Apps → **Golang Studio Code** → Uninstall, or the Start
Menu entry **Uninstall Golang Studio Code**.

The uninstaller removes the program, shortcuts, and registry entries it wrote.
It asks whether to keep your settings and extensions in `%APPDATA%\GSCode`. The
default is **Yes (keep)**. It does not delete your settings unless you choose
otherwise.

## Build the installer

### On a Windows machine

Requirements:

- Rust toolchain (stable, `x86_64-pc-windows-msvc`)
- Inno Setup 6 (<https://jrsoftware.org/isdl.php> or `winget install JRSoftware.InnoSetup`)
- Icon files in `assets\gscode\icons\` (run `bash scripts/generate-icons.sh`
  in Git Bash or WSL first)

Then, from the repository root:

```powershell
cargo build --release --package gscode
powershell -ExecutionPolicy Bypass -File windows\build-installer.ps1
```

The script finds `ISCC.exe`, builds `gscode.exe` if needed, compiles
`windows\setup-gscode.iss`, and checks the output. The result is:

```
target\release\windows-installer\setup-gscode-0.1.0.exe
```

To compile by hand instead:

```powershell
& "C:\Program Files (x86)\Inno Setup 6\ISCC.exe" windows\setup-gscode.iss
```

### With GitHub Actions

Push a tag that starts with `v` (for example `v0.1.0`), or run the
**Windows Build + Installer** workflow by hand from the Actions tab. The
workflow `.github/workflows/windows-build.yml` runs on `windows-latest` and
does these steps:

1. Builds `gscode.exe` with `cargo build --release --package gscode`
2. Compiles `windows\setup-gscode.iss` with Inno Setup
3. Uploads the artifacts `windows-installer` and `windows-binary`

For tag builds, the workflow also tries to attach the installer to the GitHub
release for that tag.

After the workflow finishes, download `setup-gscode-0.1.0.exe` from the
workflow run artifacts. Then attach it to the release:

```bash
gh release upload v0.1.0 setup-gscode-0.1.0.exe
```

## Installer settings

The installer script is `windows/setup-gscode.iss`. The app ID
`{{GSCode-Argneshin-v0.1.0}` is the stable identifier. Keep it the same in
later versions so that upgrades replace the old install.

| Setting | Value |
|---|---|
| App name | Golang Studio Code |
| Version | 0.1.0 |
| Publisher | Argneshin |
| Publisher URL | <https://argneshin.ir> |
| Updates URL | <https://github.com/DevParsi/Golang-Studio-Code/releases> |
| Output | `target\release\windows-installer\setup-gscode-0.1.0.exe` |
| Languages | English |
| Privileges | Per-user install by default (`PrivilegesRequired=lowest`); the dialog can request admin rights |

---

Copyright © Argneshin · Just DevParsi & Coffee
