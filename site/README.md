# GSCode download page

`site/download.html` is a single static page with the downloads for GSCode
v0.1.0. It has no external dependencies (no scripts, no fonts, no images).

## Links on the page

The page links to the GitHub release assets:

- `setup-gscode-0.1.0.exe` (Windows installer)
- `gscode-0.1.0-linux-x86_64.tar.xz`
- `gscode-0.1.0-linux-x86_64.tar.gz`
- `install.sh`

All links use this base URL:

```
https://github.com/DevParsi/Golang-Studio-Code/releases/download/v0.1.0/
```

## Host it on argneshin.ir

### Option A — GitHub release links only (recommended)

Copy `download.html` to your web root as `download.html` (or `download/index.html`):

```bash
scp site/download.html user@argneshin.ir:/path/to/webroot/download.html
```

Users download the files from GitHub. You do not need to upload the binaries,
and the page stays correct when a new release is published (change the version
in the links for the next release).

### Option B — host the files on argneshin.ir

Upload the release files next to the page:

```
webroot/
  download.html
  files/
    setup-gscode-0.1.0.exe
    gscode-0.1.0-linux-x86_64.tar.xz
    gscode-0.1.0-linux-x86_64.tar.gz
    install.sh
```

Then change the links in `download.html` from
`https://github.com/DevParsi/Golang-Studio-Code/releases/download/v0.1.0/<file>`
to `files/<file>`.

For the `install.sh` one-line command, keep the full URL, for example:

```
curl -fsSL https://argneshin.ir/download/files/install.sh | bash
```

`install.sh` downloads the tarball from GitHub releases by default. If you host
the tarball on argneshin.ir, set `RELEASE_URL` in `install.sh` to your URL.

## Updating for a new release

1. Replace `v0.1.0` and `0.1.0` in `site/download.html` with the new version.
2. Replace `v0.1.0` in the example command in this file.
3. Upload the page again.

---

Copyright © Argneshin · Just DevParsi & Coffee
