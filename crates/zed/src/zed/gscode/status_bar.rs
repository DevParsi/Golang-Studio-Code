//! Status bar item showing Go version.
//! Copyright © Argneshin · Just DevParsi & Coffee

use gpui::{Context, Render, Window, IntoElement};
use ui::prelude::*;
use workspace::{ItemHandle, StatusItemView};
use std::sync::OnceLock;

/// Status bar item displaying the Go version (cached on Windows to avoid repeated subprocess spawns).
pub struct GoVersionStatusItem {
    go_version: OnceLock<String>,
}

impl GoVersionStatusItem {
    pub fn new() -> Self {
        Self {
            go_version: OnceLock::new(),
        }
    }

    fn get_go_version() -> String {
        let mut cmd = std::process::Command::new("go");
        cmd.arg("version");
        let output = cmd.output();
        output
            .map(|o| {
                let stdout = String::from_utf8_lossy(&o.stdout);
                // Go version output format: "go version go1.21.0 darwin/amd64"
                stdout.split_whitespace().nth(2).unwrap_or("unknown").to_string()
            })
            .unwrap_or_else(|_| "unknown".to_string())
    }
}

impl Render for GoVersionStatusItem {
    fn render(&mut self, _window: &mut Window, _cx: &mut Context<Self>) -> impl IntoElement {
        let go_version = self.go_version.get_or_init(|| {
            // Cache the Go version on first render; subsequent renders use the cached value.
            // On Windows we would use hidden command to avoid flashing console windows.
            // On other platforms, run normally.
            GoVersionStatusItem::get_go_version()
        });
        div().child(format!("Go: {}", go_version))
    }
}

impl StatusItemView for GoVersionStatusItem {
    fn set_active_pane_item(
        &mut self,
        _active_pane_item: Option<&dyn ItemHandle>,
        _window: &mut Window,
        _cx: &mut Context<Self>,
    ) {
    }
}