# Uninstall

This guide covers how to uninstall GSCode on different operating systems.

## macOS

### Standard Installation

If you installed GSCode by downloading it from the website:

1. Quit GSCode if it's running
2. Open Finder and go to your Applications folder
3. Drag GSCode to the Trash (or right-click and select "Move to Trash")
4. Empty the Trash

### Removing User Data (Optional)

To completely remove all GSCode configuration files and data:

1. Open Finder
2. Press `Cmd + Shift + G` to open "Go to Folder"
3. Delete the following directories if they exist:
   - `~/Library/Application Support/GSCode`
   - `~/Library/Saved Application State/GSCode.savedState`
   - `~/Library/Logs/GSCode`
   - `~/Library/Caches/GSCode`

## Linux

### Standard Uninstall

If GSCode was installed using the default installation script, run:

```sh
gscode --uninstall
```

You'll be prompted whether to keep or delete your preferences. After making a choice, you should see a message that GSCode was successfully uninstalled.

If the `gscode` command is not found in your PATH, try:

```sh
$HOME/.local/gscode/gscode --uninstall
```

### Package Manager

If you installed GSCode using a package manager (such as Flatpak, Snap, or a distribution-specific package manager), consult that package manager's documentation for uninstallation instructions.

### Manual Removal

If the uninstall command fails or GSCode was installed to a custom location, you can manually remove:

- Installation directory: `~/.local/gscode` (or your custom installation path)
- Binary symlink: `~/.local/bin/gscode`
- Configuration and data: `~/.config/GSCode`

## Windows

### Standard Installation

1. Quit GSCode if it's running
2. Open Settings (Windows key + I)
3. Go to "Apps" > "Installed apps" (or "Apps & features" on Windows 10)
4. Search for "GSCode"
5. Click the three dots menu next to GSCode and select "Uninstall"
6. Follow the prompts to complete the uninstallation

Alternatively, you can:

1. Open the Start menu
2. Right-click on GSCode
3. Select "Uninstall"

### Removing User Data (Optional)

To completely remove all GSCode configuration files and data:

1. Press `Windows key + R` to open Run
2. Type `%APPDATA%` and press Enter
3. Delete the `GSCode` folder if it exists
4. Press `Windows key + R` again, type `%LOCALAPPDATA%` and press Enter
5. Delete the `GSCode` folder if it exists

## Troubleshooting

If you encounter issues during uninstallation:

- **macOS/Windows**: Ensure GSCode is completely quit before attempting to uninstall. Check Activity Manager (macOS) or Task Manager (Windows) for any running GSCode processes.
- **Linux**: If the uninstall script fails, check the error message and consider manual removal of the directories listed above.
- **All platforms**: If you want to start fresh while keeping GSCode installed, you can delete the configuration directories instead of uninstalling the application entirely.

For additional help, see our [Linux-specific documentation](./linux.md) or visit the [GSCode website](https://argneshin.ir).
