//! Helper to run subprocesses without showing a console window on Windows.
//! Copyright © Argneshin · Just DevParsi & Coffee

use std::process::Command;

/// Run a command, hiding the console window on Windows (CREATE_NO_WINDOW).
/// On other platforms this is a no-op and the command runs normally.
pub fn run_command(hidden: bool, mut cmd: Command) -> std::io::Result<std::process::Output> {
    #[cfg(target_os = "windows")]
    if hidden {
        use std::os::windows::process::CommandExt;
        cmd.creation_flags(0x08000000); // CREATE_NO_WINDOW
    }
    #[cfg(not(target_os = "windows"))]
    let _ = hidden;
    cmd.output()
}