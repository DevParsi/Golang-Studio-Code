# GSCode Release Checklist

Use this checklist for each release. Run every command from the repository root.
Replace `v0.1.0` with the new version and `0.1.0` with the bare version number.
Replace `<run-id>` with the GitHub Actions run ID that built the Windows installer.

## 1. Pre-release checklist

- Update `CHANGELOG.md`, `GSC_VERSION.txt`, and `crates/gscode_meta/src/lib.rs`.
- (Optional) Put the final logo in `assets/gscode/logo.*` and run
  `bash scripts/generate-icons.sh`. The build works without generated icons.
- Build the Linux release binary and tarballs:

```bash
bash scripts/build-release-linux.sh
```

- Verify the binary and tarballs:

```bash
strip --strip-all target/release/gscode
strings -a target/release/gscode | grep -Fc "v0.1.0"   # must be > 0
file target/release/gscode                               # must be "stripped"
tar -tJf target/release/gscode-0.1.0-linux-x86_64.tar.xz   # only "gscode"
sha256sum target/release/gscode \
  target/release/gscode-0.1.0-linux-x86_64.tar.xz \
  target/release/gscode-0.1.0-linux-x86_64.tar.gz
```

- Run the local checks: `bash -n install.sh scripts/*.sh` and confirm the
  README license attribution line is unchanged.
- Commit all changes with the project identity:

```bash
git config user.name "Just DevParsi"
git config user.email "info@argneshin.ir"
git add -A
git commit -m "v0.1.0: <summary>"
```

## 2. Push to main first

Do this before you tag or create the release. If `main` has commits that your
branch does not have, `git push origin HEAD:main` is rejected. Merge `main`
into your branch first.

```bash
git fetch origin main
git merge origin/main --no-edit
git push origin HEAD:main
```

## 3. Tag the commit that is on main

```bash
git tag -a v0.1.0 -m "v0.1.0 — first public GSCode release"
git push origin v0.1.0
```

Do not force-push a tag. If the tag must change, delete nothing and use a new
version number instead.

## 4. Verify tag ancestry

```bash
git fetch origin main
git merge-base --is-ancestor v0.1.0 origin/main && echo "OK: tag on main" || echo "FAIL: tag not on main"
```

Continue only when this prints `OK: tag on main`.

## 5. Create the GitHub release

`--verify-tag` makes `gh` fail if the tag is not on the remote. Do not use
`--target main` with an existing tag: `gh` uses the tag's commit.

```bash
gh release create v0.1.0 \
  --title "v0.1.0" \
  --notes-file CHANGELOG.md \
  --verify-tag
```

## 6. Upload Linux assets

```bash
gh release upload v0.1.0 \
  install.sh \
  target/release/gscode-0.1.0-linux-x86_64.tar.xz \
  target/release/gscode-0.1.0-linux-x86_64.tar.gz
```

## 7. Windows installer path

Option 1: CI (pushing the `v0.1.0` tag triggers
`.github/workflows/windows-build.yml`):

```bash
gh run list --workflow windows-build.yml --limit 5
gh run download <run-id> -n windows-installer -D ./windows-installer
gh release upload v0.1.0 ./windows-installer/setup-gscode-0.1.0.exe
```

Option 2: on a Windows machine, from the repository root in PowerShell:

```powershell
powershell -ExecutionPolicy Bypass -File windows\build-installer.ps1
gh release upload v0.1.0 target\release\windows-installer\setup-gscode-0.1.0.exe
```

Check that the installer appears at
`https://github.com/DevParsi/Golang-Studio-Code/releases/download/v0.1.0/setup-gscode-0.1.0.exe`.

## 8. Mark the old release as pre-release

```bash
gh release edit v0.215.3 --prerelease
```

Do not delete the old release.

## 9. Post-release verification

```bash
# Assets exist and the URLs respond
curl -fsSI -L https://github.com/DevParsi/Golang-Studio-Code/releases/download/v0.1.0/install.sh
curl -fsSI -L https://github.com/DevParsi/Golang-Studio-Code/releases/download/v0.1.0/gscode-0.1.0-linux-x86_64.tar.xz
curl -fsSI -L https://github.com/DevParsi/Golang-Studio-Code/releases/download/v0.1.0/gscode-0.1.0-linux-x86_64.tar.gz
curl -fsSI -L https://github.com/DevParsi/Golang-Studio-Code/releases/download/v0.1.0/setup-gscode-0.1.0.exe
```

- Download each asset and compare its SHA-256 sum with the local file.
- On a clean Linux VM (x86_64), run the one-line install and start the app:

```bash
curl -fsSL https://github.com/DevParsi/Golang-Studio-Code/releases/download/v0.1.0/install.sh | bash
gscode --version
```

- Open Help > About and confirm it shows `v0.1.0`, the Argneshin attribution,
  and the website `https://argneshin.ir`.
- On Windows, run `setup-gscode-0.1.0.exe`, then confirm the About dialog shows
  `v0.1.0` and uninstall removes the shortcuts.
- Check `site/download.html` links point to the uploaded assets.

## 10. Rollback notes

- Do NOT force-push and do NOT delete releases or tags.
- If a defect is found, fix it on `main` and publish a new patch version
  (`v0.1.1`) with the same checklist. Mark the broken release as a pre-release
  with `gh release edit v0.1.0 --prerelease` and add a note to its description.
