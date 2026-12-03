# Firefox Proton Anti-Nova Theme

A faithful CSS theme and icon pack that restores Firefox's classic **Proton** interface and iconography on modern Firefox builds where the **Nova** redesign is enabled by default.

---

## About This Project

Mozilla's **Nova** redesign introduces pill-shaped buttons, wider corner radii, violet accent tints, translucent backgrounds, and redesigned icons across Firefox. As the `browser.nova.enabled` preference is phased out and Nova becomes mandatory, **Firefox Proton Anti-Nova Theme** provides a clean, self-contained way to keep the familiar **Proton** look and feel.

**What it does:**
- Restores the classic Proton visual language across the entire browser interface (`userChrome.css`).
- Replaces Nova's icons with the original Proton vector icons across both the browser chrome and internal pages (`proton-icons.css`, `proton-content-icons.css` + `icons/`).
- Brings internal Firefox pages back in line with Proton's clean styling (`userContent.css`).
- Works purely through Firefox's built-in user stylesheets—no browser binaries or internal archives need to be modified.

---

## Preview

https://github.com/user-attachments/assets/ae886d5d-e59d-487f-9e87-dbf26a0b8484

---

## What's Covered

### Design System & Themes
- **Full Theme Support:** Works seamlessly with Light Mode, Dark Mode, System Auto, and Private Browsing windows, while respecting custom AMO themes, Linux GTK/system themes, and High Contrast (`forced-colors`) mode.
- **Classic Proton Colors:** Replaces Nova's violet tints and pastel gradients with Proton's neutral surfaces and signature blue/cyan accents.
- **Balanced Proportions:** Reverts Nova's heavily rounded pill shapes and oversized popups back to Proton's tighter, more restrained corners, and restores square web viewport corners.
- **UI Densities & Platforms:** Designed and tested primarily on macOS, with support for Windows, Linux, and Normal, Compact, and Touch densities.

### Tabs, Tab Groups & Containers
- **Floating Tabs:** Restores Proton's detached floating active tab appearance, subtle drop shadow, and classic close button.
- **Tab Groups:** Brings back Proton's rounded rectangular group pills, inverted collapsed pills, continuous bottom underline, native color palette, and group editor swatches.
- **Container Tabs:** Preserves classic top container indicator lines on tabs and clean text-and-icon indicators in the address bar.
- **Hover Previews:** Restores compact Proton styling for both single-tab previews and tab group hover menus.

### Address Bar & Search
- **Classic Megabar:** Restores Proton's focused outline, clean expansion geometry, neutral drop shadow, and flat search engine switcher.
- **Results Dropdown:** Aligns the suggestions panel with Proton's top separator line, classic title/URL separator, selection highlights, and Proton-styled tab group and switch-to-tab badges.

### Complete Proton Icon Pack
- Includes a local set of pure Proton SVG icons covering navigation controls, toolbar buttons, sidebar toggles (left and right positions), tab strip actions, address bar controls, search sources, findbar buttons, context/application menus, and internal Firefox pages.
- Dynamically adapts icon colors to your active theme while preserving colored states (such as bookmarked stars, active downloads, and security indicators).

### Menus, Chrome & Internal Pages
- **Browser Chrome:** Restores the classic Firefox Account banner in the application menu, Proton-styled context menus, Findbar, Sidebar splitters, Picture-in-Picture controls, and the labeled Private Browsing indicator.
- **Internal Pages:** Applies Proton styling to built-in pages such as Settings (`about:preferences`), Add-ons (`about:addons`), New Tab / Home (`about:newtab`, `about:home`), Firefox View, Private Browsing, Keyboard Shortcuts, and diagnostic pages—while intentionally leaving `about:blank`, Reader Mode, and Developer Tools untouched.

---

## Installation

**Prerequisite:** Use the latest version of Firefox.

1. **Enable custom stylesheets in Firefox:**
   - Open a new tab and go to `about:config`.
   - Accept the warning if prompted.
   - Search for `toolkit.legacyUserProfileCustomizations.stylesheets` and set it to **`true`**.
   - Search for `svg.context-properties.content.enabled` and set it to **`true`**.

2. **Open your Firefox profile folder:**
   - Go to `about:support`.
   - Find the **Profile Folder** row and click **Open Folder** (or **Show in Finder** on macOS).

3. **Install the theme:**
   - Download the [latest release](https://github.com/JibsouX/firefox-proton-anti-nova-theme/releases).
   - Copy the entire `chrome/` folder into your Firefox profile folder.
   - *(Already have your own `userChrome.css` or `userContent.css`? See the [subfolder `@import` setup](#advanced-using-alongside-existing-custom-css) below instead of overwriting your files.)*

4. **Restart Firefox:**
   - Fully quit and relaunch Firefox for all changes to take effect.

---

### Advanced: Using Alongside Existing Custom CSS

If you already maintain your own `userChrome.css` / `userContent.css`, you can keep this theme isolated in a subfolder inside your profile's `chrome/` directory and load it via `@import`:

1. Place the contents of this repository's `chrome/` folder inside `chrome/firefox-proton-anti-nova-theme/`:

```text
chrome/
├── userChrome.css
├── userContent.css
└── firefox-proton-anti-nova-theme/
    ├── userChrome.css
    ├── userContent.css
    ├── proton-icons.css
    ├── proton-content-icons.css
    └── icons/
```

2. Add the `@import` line at the **very top** of your existing `chrome/userChrome.css` and/or `chrome/userContent.css` (before any `@namespace` or CSS rules, and after `@charset` if present):

```css
/* chrome/userChrome.css */
@import url("firefox-proton-anti-nova-theme/userChrome.css");
```

```css
/* chrome/userContent.css */
@import url("firefox-proton-anti-nova-theme/userContent.css");
```

All internal `@import` directives and `icons/` paths resolve relative to the theme's own files automatically, keeping your personal rules completely separate.

> **Tip (`git clone`):** You can also clone the repository directly into your profile's `chrome/` folder (`git clone https://github.com/JibsouX/firefox-proton-anti-nova-theme.git`) and update later with `git pull`. In that case, include the repository's `chrome/` directory in your import paths:
> - `@import url("firefox-proton-anti-nova-theme/chrome/userChrome.css");`
> - `@import url("firefox-proton-anti-nova-theme/chrome/userContent.css");`

---

## Updating & Uninstalling

- **To update:** Replace the `chrome/` folder (or the `firefox-proton-anti-nova-theme/` subfolder if using `@import`) with the latest version and restart Firefox. If you don't see changes immediately, clear the startup cache in `about:support` (**Clear startup cache…**).
- **To uninstall:** Delete (or rename) the `chrome/` folder inside your profile directory—or remove the subfolder and `@import` lines—and restart Firefox.

---

## Notes & License

- Built against Firefox's native Proton design tokens and SVG assets.
- Original Firefox icons and derived styles are subject to the **Mozilla Public License 2.0 (MPL-2.0)**.
