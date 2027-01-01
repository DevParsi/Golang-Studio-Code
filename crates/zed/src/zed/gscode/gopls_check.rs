//! Startup check for gopls binary.
//! Copyright © Argneshin · Just DevParsi & Coffee

use gpui::App;
use super::util;

/// Checks if gopls is available on PATH.
pub fn is_gopls_available() -> bool {
    let mut cmd = std::process::Command::new("gopls");
    cmd.arg("version");
    util::run_command(true, cmd)
        .map(|o| o.status.success())
        .unwrap_or(false)
}

/// Suggests installing gopls if missing.
pub fn suggest_gopls_install(cx: &mut App) {
    if is_gopls_available() {
        return;
    }
    log::warn!(
        "gopls not found. Suggest running: go install golang.org/x/tools/gopls@latest"
    );
    // In a full implementation, this would show a notification.
    // For now, we log the suggestion.
    let _ = cx;
}