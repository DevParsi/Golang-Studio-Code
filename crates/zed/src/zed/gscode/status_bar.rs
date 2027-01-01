//! Status bar item showing Go version.
//!
//! Copyright © Argneshin · Just DevParsi & Coffee

use gpui::{Context, Render, Window, IntoElement};
use std::process::Command;
use ui::prelude::*;
use workspace::{ItemHandle, StatusItemView};

/// Status bar item displaying the Go version.
pub struct GoVersionStatusItem;

impl GoVersionStatusItem {
    pub fn new() -> Self {
        Self
    }

    fn get_go_version() -> String {
        Command::new("go")
            .arg("version")
            .output()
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
        let go_version = Self::get_go_version();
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