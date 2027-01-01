# Changelog

## v0.1.1

- Fixed Windows console (CMD) window flashing caused by background Go/gopls subprocesses
- Applied CREATE_NO_WINDOW to GSCode subprocess calls on Windows
- Cached Go version status bar check to avoid repeated subprocess spawns
- Disabled/configured GSCode auto-update to avoid Zed updater prompts and console windows
- Windows installer now versioned 0.1.1

## v0.1.0

First public GSCode release under GSCode's own SemVer 2.0.0 versioning.

### Rebranding

- All user-visible upstream strings replaced with GSCode (Welcome, Vulkan warning,  Code references, extension upsell banners, agent onboarding modals, font picker)
- Font display names: .GSCodeMono / .GSCodeSans
- About dialog with Argneshin attribution and version v0.1.0
- Copyright: "Copyright © Argneshin · Just DevParsi & Coffee"
- Upstream attribution kept in the README's "Based on" section and in the GPL-3.0 license
- GPL-3.0 copyright headers in source files preserved (legal requirement)
- Settings descriptions, language model provider views, AI onboarding, title bar, debugger onboarding, collab notifications, CLI help and error messages, update notifications, and app menus now say GSCode

### Go integration

- Default gopls configuration in lsp.gopls.initialization_options
- Go version indicator in status bar
- Startup check: notification when gopls is missing

### Distribution

- install.sh one-line installer with --system and --uninstall support
- Desktop entry and icon installation
- Linux x86_64 tarballs

### Versioning

- GSCode adopts its own vX.Y.Z (SemVer 2.0.0), independent from the upstream editor
- VERSIONING.md documents scheme, immutability, and ordering rules
- Prior v0.215.3 tag preserved as historical pre-release

### Not yet included (deferred)

- Delve debugger integration
- Test Explorer
- gomodifytags, gotests
- pprof profiler
- Final logo (placeholder in use)

## v0.215.3 (Initial GSCode Release)

- Forked from upstream v0.215.3
- Rebranded to Golang Studio Code (GSCode) by Argneshin
- Default Go configuration for gopls
- About dialog with Argneshin attribution
- Go run/test tasks
- Status bar showing Go version

## Attribution

- Built by Argneshin
- Website: https://argneshin.ir
- Based on the upstream editor under GPL-3.0 (see README for the attribution line)
