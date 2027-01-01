# Command-line Interface

GSCode has a CLI, on Linux this should come with the distribution's GSCode package (binary name can vary from distribution to distribution, `gscode` will be used later for brevity).
For macOS, the CLI comes in the same package with the editor binary, and could be installed into the system with the `cli: install` GSCode command which will create a symlink to the `/usr/local/bin/zed`.
It can also be built from source out of the `cli` crate in this repository.

Use `gscode --help` to see the full list of capabilities.
General highlights:

- Opening another empty GSCode window: `gscode`

- Opening a file or directory in GSCode: `gscode /path/to/entry` (use `-n` to open in the new window)

- Reading from stdin: `ps axf | gscode -`

- Starting GSCode with logs in the terminal: `gscode --foreground`

- Uninstalling GSCode and all its related files: `gscode --uninstall`
