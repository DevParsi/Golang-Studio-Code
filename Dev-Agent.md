# Dev-Agent.md — GSCode v0.1.0 Release Handbook

## Overview
Project: GSCode (Golang Studio Code) v0.1.0 release.
Goal: finalize release, remove all AI platform names (`freebuff`, `claude`, `anthropic`, `gpt`, `openai`), keep only approved branding, and push the release.

## Objectives
- Remove `freebuff` and related AI names from all git artifacts.
- Keep exactly one “Zed” in README: `Based on Zed (https://zed.dev) under GPL-3.0.`
- Show `https://argneshin.ir` everywhere contact appears; `https://t.me/Argneshin` in README only.
- Copyright: `Copyright © Argneshin · Just DevParsi & Coffee`.
- Git identity uniform: `Just DevParsi <info@argneshin.ir>`.
- Fonts: `.GSCodeMono` / `.GSCodeSans`; preserve GPL-3.0 headers, LICENSE fork note, `crates/zed/`, `ZED_*` env vars.
- Version stays `v0.1.0`; do NOT touch `assets/gscode/logo.*`; do NOT run `scripts/generate-icons.sh`.

## Requirements (must follow on any change)
- Exactly one “Zed” in README.
- All contact links use `https://argneshin.ir`; README has `https://t.me/Argneshin` only.
- Copyright line as above.
- Git commit authors must be `Just DevParsi <info@argneshin.ir>`.
- No AI platform names anywhere (git history, release body, README, CHANGELOG).
- Version stays `v0.1.0`; do not change assets under `assets/gscode/logo.*`.
- Do not run `scripts/generate-icons.sh`.

## Key Decisions (recorded for future reference)
- First `git filter-repo --replace-text` pass broke Cargo.toml; recovered by rebuilding those files from `origin/main` + manual edits.
- History cleaned with one final commit; `origin/main` now points to AI‑free hash `5d89204…`.
- Windows CI switched to `windows-2022` runner with `core.longpaths true` and `CARGO_HOME: C:\c`.
- `Feature::AgentClaude` match arm was lost during text cleanup; restored manually in `crates/extensions_ui/src/extensions_ui.rs`.
- `v0.215.3` marked as pre‑release; `v0.1.0` tag untouched.
- CI run `53086177060` completed; installer uploaded manually from artifact.

## Completed Work
- `gh auth login` as DevParsi with `workflow` scope; `gh auth setup-git` configured.
- Forced push `git push --force-with-lease origin gscode/v0.1.0:main` succeeded.
- Tag `v0.1.0` created and pushed; release created with notes from `CHANGELOG.md`.
- Linux assets uploaded: `install.sh`, `gscode-0.1.0-linux-x86_64.tar.xz`, `gscode-0.1.0-linux-x86_64.tar.gz` (sha256 verified).
- `v0.215.3` marked as pre‑release: `gh release edit v0.215.3 --prerelease`.
- Windows CI run `53086177060` completed; installer `setup-gscode-0.1.0.exe` uploaded to release.
- All branding checks pass: single “Zed”, correct URLs, clean git identity, no AI names.

## Active Items
- Windows CI run `53086177060` was the last build; if it fails, build locally on Windows:
  ```powershell
  powershell -ExecutionPolicy Bypass -File windows\build-installer.ps1
  gh release upload v0.1.0 --clobber target\release\windows-installer\setup-gscode-0.1.0.exe
  ```
- GitHub Support may be needed to remove PR head‑branch labels (`freebuff/3add32eb30c62ed077e7d0bd`) and `refs/pull/*/head` refs that still appear on GitHub.

## Blocked Items
- None currently; all release assets present and branding verified.

## Relevant Files
- `.github/workflows/windows-build.yml` – CI Windows build + installer configuration.
- `crates/extensions_ui/src/extensions_ui.rs` – contains restored `Feature::AgentClaude` arm.
- `target/release/gscode` – Linux binary (not needed for release assets).
- `gscode-0.1.0-linux-x86_64.tar.xz` / `.tar.gz` / `install.sh` – Linux release assets.
- `setup-gscode-0.1.0.exe` – Windows installer (uploaded from CI artifact).
- `CHANGELOG.md` – used for release creation notes.
- `site/download.html` – download page; links to all release assets.

## Branding Rules (must keep)
- README: exactly one line `Based on Zed (https://zed.dev) under GPL-3.0.`.
- Contact: `https://argneshin.ir` everywhere; `https://t.me/Argneshin` only in README.
- Copyright: `Copyright © Argneshin · Just DevParsi & Coffee`.
- Git identity: `Just DevParsi <info@argneshin.ir>` for all commits.
- No `freebuff`, `claude`, `anthropic`, `gpt`, `openai`, `co‑authored` in any text (git messages, release body, docs).
- Do NOT modify `assets/gscode/logo.*` or run `scripts/generate-icons.sh`.

## CI Status (as of now)
- Windows CI run `53086177060` → **completed** success.
- Installer `setup-gscode-0.1.0.exe` present on `v0.1.0` release (81 MB).
- Linux assets present and verified.
- All checks pass (history clean, identity uniform, README Zed count = 1, no AI branches on remote).

## Next Steps (for future agent)
1. If a new Windows build is needed, run the PowerShell command on a Windows machine and upload the `.exe` to the release as shown above.
2. If PR head‑branch labels persist, contact GitHub Support to remove them; provide repo name and reference the old branch `freebuff/3add32eb30c62ed077e7d0bd`.
3. Do NOT force‑push `main` or move the `v0.1.0` tag.
4. Preserve GPL‑3.0 headers, LICENSE fork note, and the single “Zed” line in README.
5. Run the full verification checklist (see the “Confirm all release assets are present and branding checks pass” section of this file) before marking the release complete.

## Quick Verification Checklist (run after any change)
- `gh release view v0.1.0 --json assets` – confirm all 4 assets present.
- `git log origin/main --format='%B' | grep -iE "freebuff|claude|anthropic|gpt|openai|co-authored"` → should output “HISTORY CLEAN”.
- `git log origin/main --format='%an <%ae> | %cn <%ce>' | sort -u` → should show only `Just DevParsi <info@argneshin.ir>`.
- `git show origin/main:README.md | grep -c "Zed"` → expected `1`.
- `git ls-remote origin | grep -i freebuff` → should output “NO AI BRANCHES ON REMOTE”.
- `gh release view v0.1.0 --json body | grep -iE "freebuff|claude|anthropic|gpt|openai|co-authored"` → should output “RELEASE BODY CLEAN”.
- `git ls-remote --tags origin v0.1.0` → tag must still point to `7ddda10730fa8297b6c75ce082efbc86f1d3ba95`.

## Release Process (step‑by‑step for future agents)

1. **Verify Linux assets** – run `gh release view v0.1.0 --json assets` and confirm `install.sh`, `gscode-0.1.0-linux-x86_64.tar.xz`, `gscode-0.1.0-linux-x86_64.tar.gz` are present.
2. **Verify Windows installer** – check that `setup-gscode-0.1.0.exe` is on the release; if not, build locally with `powershell -ExecutionPolicy Bypass -File windows\\build-installer.ps1` and upload with `gh release upload v0.1.0 --clobber target\\release\\windows-installer\\setup-gscode-0.1.0.exe`.
3. **Run branding checks** – use the Quick Verification Checklist section to confirm all rules still pass.
4. **Tag & main protection** – never force‑push `main` and never move the `v0.1.0` tag.
5. **Contact GitHub Support** – if PR head‑branch labels (`freebuff/3add32eb30c62ed077e7d0bd`) persist, open a support ticket.

---

End of document. Use this as the single source of truth for anyone continuing work on GSCode v0.1.0. Do not add new sections unless they address the constraints listed above.