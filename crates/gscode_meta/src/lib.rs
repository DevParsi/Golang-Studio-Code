//! GSCode metadata and attribution.
//!
//! Copyright © Argneshin · Just DevParsi & Coffee

/// The product name.
pub const PRODUCT_NAME: &str = "Golang Studio Code";

/// The short name.
pub const SHORT_NAME: &str = "GSCode";

/// The team name.
pub const TEAM_NAME: &str = "Argneshin";

/// The website.
pub const WEBSITE: &str = "https://argneshin.ir";

/// The contact email (About dialog only).
pub const CONTACT_EMAIL: &str = "info@argneshin.ir";

/// The GSCode version, displayed as `vX.Y.Z`.
pub const VERSION: &str = "v0.1.1";

/// Base Zed version from which GSCode is forked.
pub const BASE_ZED_VERSION: &str = "0.215.3";

/// Returns the attribution string for the About dialog.
pub fn attribution() -> String {
    format!(
        "Golang Studio Code (GSCode) {}\nBuilt by Argneshin\nWebsite: https://argneshin.ir\nEmail: info@argneshin.ir\n\nBased on Zed (https://zed.dev) under GPL-3.0",
        VERSION
    )
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn test_constants() {
        assert_eq!(PRODUCT_NAME, "Golang Studio Code");
        assert_eq!(SHORT_NAME, "GSCode");
        assert_eq!(TEAM_NAME, "Argneshin");
        assert_eq!(WEBSITE, "https://argneshin.ir");
        assert_eq!(VERSION, "v0.1.1");
    }

    #[test]
    fn test_attribution_format() {
        let attr = attribution();
        assert!(attr.contains("Golang Studio Code"));
        assert!(attr.contains("GSCode"));
        assert!(attr.contains("v0.1.1"));
        assert!(attr.contains("Built by Argneshin"));
        assert!(attr.contains("https://argneshin.ir"));
        assert!(attr.contains("info@argneshin.ir"));
        assert!(attr.contains("Based on Zed"));
        assert!(attr.contains("GPL-3.0"));
    }
}