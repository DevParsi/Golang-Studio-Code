//! Startup check for gopls binary.
//!
//! Copyright © Argneshin · Just DevParsi & Coffee

use gpui::App;
use std::process::Command;

/// Checks if gopls is available on PATH.
pub fn is_gopls_available() -> bool {
    Command::new("gopls")
        .arg("version")
        .output()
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