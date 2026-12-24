# Firefox Proton Anti-Nova Theme

A faithful CSS theme and icon pack that restores Firefox's classic **Proton** interface and iconography on modern Firefox builds where the **Nova** redesign is mandatory (**Firefox 162+**) or enabled by default.

## Table of Contents

| Section | What's inside |
| :--- | :--- |
| 1. [About This Project](#about-this-project) | Overview of what the theme restores and how it works |
| 2. [Preview](#preview) | Video walkthrough of the theme |
| 3. [What's Covered](#whats-covered) | Full list of restored Proton UI, icons, New Tab, Screenshots & PDF.js features |
| 4. [**Installation**](#installation) | **Required `about:config` flags** & step-by-step setup |
| &nbsp;&nbsp;&nbsp;&nbsp;↳ [Windows Startup Tip](#optional-windows-only-prevent-the-brief-nova-flash-at-startup) | Disable the brief Nova flash on startup (Skeleton UI) |
| &nbsp;&nbsp;&nbsp;&nbsp;↳ [Advanced (`@import`)](#advanced-using-alongside-existing-custom-css) | Use alongside your own `userChrome.css` / `userContent.css` | 
| &nbsp;&nbsp;&nbsp;&nbsp;↳[Advanced: Local git copy](#advanced-local-git-copy) | Local copy of this git repository |
| 5. [**Troubleshooting**](#troubleshooting) | **Fix solid black icons**, startup cache & common setup issues |
| 6. [Updating & Uninstalling](#updating--uninstalling) | How to update cleanly or revert to default Firefox |
| 7. [Notes & License](#notes--license) | Known Firefox 162+ limitations, technical notes & MPL-2.0 license |

> [!IMPORTANT]
> **Firefox 162+ Notice:** Starting with **Firefox 162.0**, `browser.nova.enabled` and `browser.newtabpage.activity-stream.nova.enabled` are **locked to `true`** in `about:config`—native Proton fallback is no longer available in Firefox itself, and Mozilla has begun removing native Proton paths from built-in icons.
>
> Because this theme does **not** rely on those preferences and bundles its own local 227-icon Proton SVG pack, it continues restoring Proton seamlessly on Firefox 162+.

---

## About This Project

Mozilla's **Nova** redesign introduces pill-shaped buttons, wider corner radii, violet accent tints, translucent backgrounds, and redesigned icons across Firefox—including its built-in PDF viewer. Now that Firefox 162 has locked Nova on and phased out the native Proton fallback, **Firefox Proton Anti-Nova Theme** provides a clean, self-contained way to keep the familiar **Proton** look and feel.

**What it does:**
- Restores the classic Proton visual language across the entire browser interface (`userChrome.css`).
- Replaces Nova's icons with the original Proton vector icons across the browser chrome, modal subdialogs, and internal pages (`proton-icons.css`, `proton-content-icons.css` + `icons/`).
- Brings internal Firefox pages and modal subdialogs back in line with Proton's clean styling (`userContent.css`, `proton-incontent-colors.css`).
- Restores the native Proton UI for Firefox's built-in PDF.js viewer (`proton-pdfjs.css`), even with `pdfjs.enableNova` enabled, without affecting regular websites.
- Works purely through Firefox's built-in user stylesheets—no browser binaries or internal archives need to be modified.

---

## Preview

https://github.com/user-attachments/assets/ae886d5d-e59d-487f-9e87-dbf26a0b8484

---

## What's Covered

### Design System & Themes
- **Full Theme Support:** Works seamlessly with Light Mode, Dark Mode, System Auto, and Private Browsing windows (restoring neutral Proton dark chrome and sidebars while respecting `browser.theme.dark-private-windows`), as well as custom AMO themes (preserving theme colors and `icons_attention` while neutralizing Nova violet leaks), Linux GTK/system themes (restoring Proton chrome tokens, buttons, and status banners under GTK alongside full Proton colors on internal pages and modal subdialogs without needing to disable `browser.theme.native-theme`, while standalone OS XUL windows continue respecting GTK), and High Contrast (`forced-colors` / `prefers-contrast`) modes.
- **Classic Proton Colors:** Replaces Nova's violet tints and pastel gradients with Proton's neutral surfaces, signature blue/cyan accents, and authentic 50% translucent address bar focus ring across macOS, Windows, and Linux.
- **Balanced Proportions:** Reverts Nova's heavily rounded pill shapes and oversized popups back to Proton's tighter, more restrained corners, and restores square web viewport corners (plus classic Split View styling).
- **UI Densities & Platforms:** Designed and tested primarily on macOS, with full cross-platform support for Windows, Linux, and Normal, Compact, and Touch densities.

### Tabs, Tab Groups & Containers
- **Floating Tabs:** Restores Proton's detached floating active tab appearance, subtle drop shadow, and classic close button (horizontal and vertical tabs).
- **Tab Groups:** Brings back Proton's rounded rectangular group pills, inverted collapsed pills, continuous bottom underline, native color palette, menu chiclets, and group editor swatches.
- **Container Tabs:** Preserves classic top container indicator lines on tabs and clean text-and-icon indicators in the address bar.
- **Hover Previews:** Restores compact Proton styling for both single-tab previews and tab group hover menus.

### Address Bar & Search
- **Classic Megabar:** Restores Proton's translucent focus outline, clean expansion geometry, neutral drop shadow, native icon contrast, flat search engine switcher, and properly sized/colored active Translation badges.
- **Results Dropdown (`UrlbarView`):** Restores Proton's top separator line, classic title/URL separator, title-aligned favicons with Proton-colored link-type badges (bookmark star, history clock, open/synced tab, and pinned indicators on Firefox 162, adapting automatically for contrast under AMO, Linux GTK, and High Contrast themes, including two-line wrap mode), square rich-suggestion icons, Actions mode buttons, selection highlights, and Proton-styled switch-to-tab, container name, and tab group chips.

### Complete Proton Icon Pack
- Includes a curated local set of **227 pure Proton SVG icons** covering navigation controls, toolbar buttons, sidebar toggles (left and right positions), tab strip actions, address bar controls, search sources, findbar buttons, context/application menus, container pickers, doorhangers (passwords, saved cards, extensions, WebRTC), print preview, modal subdialogs, and internal Firefox pages.
- Dynamically adapts icon colors to your active theme while preserving colored states (such as bookmarked stars, active downloads, translation indicators, saved credit card brand logos, and security icons).

### Menus, Chrome, Internal Pages & PDF Viewer
- **Browser Chrome & Extension Popups:** Restores the classic Firefox Account banner in the application menu, native OS context menus alongside Proton-styled panels/popups, `8px` extension popup corners while preserving dynamic extension backgrounds, floating infobars, Trust Panel, Downloads panel, Findbar (height, focus outline & shadow), Sidebar cards/splitters (including expand-on-hover hairline borders and `8px` bookmark rows), docked DevTools border, Picture-in-Picture controls (including audio toggle and speed slider track), and the labeled Private Browsing indicator.
- **New Tab & Home (`about:newtab`, `about:home`):** Restores Proton's `120px` shortcut columns, fixed `64px` tiles, and rounded hover cards, aligns story cards, `…` buttons, widget frames, and the idle Focus Timer play button with Proton, fixes Picture of the Day stacking under the sticky search bar, and preserves custom user wallpapers by default.
- **Internal Pages, Modal Subdialogs & Screenshots:** Applies Proton styling across built-in pages—including Settings (`about:preferences`), Add-ons (`about:addons`), Firefox View, Private Browsing (`about:privatebrowsing` with restored info title, `52px` search bar, classic gradient backdrop, and Proton search glass), Onboarding (`about:welcome` flair badges and controls), Keyboard Shortcuts, diagnostic pages (`about:support`, `about:config`, `about:asrouter`, etc.), Preferences and chrome modal subdialogs (Connection Settings, HTTPS-Only/DoH exceptions, Certificates, Clear Data / `Ctrl+Shift+Del`, Saved Addresses & Payment Methods, Print Preview `Ctrl+P`, Bookmark Properties, Forget About This Site, prompts, etc.), and the built-in **Screenshots** overlay & preview modal (`⌘+Shift+S` / `Ctrl+Shift+S`)—while leaving regular websites, `about:blank`, Reader Mode, and Developer Tools untouched.
- **Built-in PDF Viewer (`PDF.js`):** Restores the classic `32px` Proton PDF toolbar, `2px` buttons and zoom dropdown (with native Proton dropdown arrow), doorhanger arrows, responsive toolbar breakpoints, findbar, sidebar/thumbnails, signature cards, dialogs, vertical highlight color picker, comments, and sliders across all PDFs (`https://`, `file://`, `blob:`, `data:`).

---

## Installation

**Prerequisite:** Use the latest version of Firefox.

1. **Enable custom stylesheets and SVG icon coloring in Firefox:**
   - Open a new tab and go to `about:config`.
   - Accept the warning if prompted.
   - Search for `toolkit.legacyUserProfileCustomizations.stylesheets` and set it to **`true`**.
   - Search for `svg.context-properties.content.enabled` and set it to **`true`** *(required so Proton icons adapt to your theme colors instead of appearing solid black)*.

2. 2. **Open your Firefox profile folder:**
   - Go to `about:support`.
   - Find the **Profile Folder** row (called **Profile Directory** on Linux) and click **Open Folder** (Windows), **Show in Finder** (macOS), or **Open Directory** (Linux).
   - **Windows (Microsoft Store / MSIX version):** The **Open Folder** button in `about:support` (and `about:profiles`) often fails due to MSIX container virtualization, and `%APPDATA%\Mozilla\Firefox\Profiles\` may be empty. Instead, press `Win+R`, open `%LOCALAPPDATA%\Packages\`, then navigate to:
     ```text
     Mozilla.Firefox_<id>\LocalCache\Roaming\Mozilla\Firefox\Profiles\<your-profile>\
     ```
     *(Look for the folder starting with `Mozilla.Firefox_` — or `Mozilla.MozillaFirefox_` for standalone MSIX builds. You can check the exact `<your-profile>` name in `about:support` or `about:profiles`.)*

3. **Install the theme:**
   - Go to the [latest release](https://github.com/JibsouX/firefox-proton-anti-nova-theme/releases), scroll down to **Assets**, and download **`chrome.zip`** (or download the repository ZIP from the green **`<> Code`** button).
   - Unzip it and copy the `chrome/` folder into your Firefox profile folder.
   - *(Already have your own `userChrome.css` or `userContent.css`? See the [subfolder `@import` setup](#advanced-using-alongside-existing-custom-css) below instead of overwriting your files.)*

4. **Restart Firefox:**
   - Fully quit and relaunch Firefox for all changes to take effect.
   - **Windows tip:** Simply closing the window with `X` can sometimes leave a `firefox.exe` process running in the background, preventing the theme from loading. Use **Menu → Exit** (`Ctrl+Shift+Q`) or `about:support` → **Clear startup cache…** to restart cleanly—no Windows reboot needed.

---

### Optional (Windows only): Prevent the brief Nova flash at startup

On Windows, Firefox draws a native placeholder window (**Skeleton UI**) before `userChrome.css` is loaded, which can cause Nova's UI to flash for a split second on startup. (macOS and Linux do not use Skeleton UI.)

To disable it:
1. Open `about:config` in Firefox.
2. Search for **`browser.startup.preXulSkeletonUI`** and set it to **`false`**.
3. Restart Firefox.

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
    ├── proton-incontent-colors.css
    ├── proton-icons.css
    ├── proton-content-icons.css
    ├── proton-pdfjs.css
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

All internal `@import` directives (`proton-incontent-colors.css`, `proton-icons.css`, `proton-content-icons.css`, `proton-pdfjs.css`) and `icons/` paths resolve relative to the theme's own files automatically, keeping your personal rules completely separate.

> **Tip (`git clone`):** You can also clone the repository directly into your profile's `chrome/` folder (`git clone https://github.com/JibsouX/firefox-proton-anti-nova-theme.git`) and update later with `git pull`. In that case, include the repository's `chrome/` directory in your import paths:
> - `@import url("firefox-proton-anti-nova-theme/chrome/userChrome.css");`
> - `@import url("firefox-proton-anti-nova-theme/chrome/userContent.css");`

---

### Advanced: Local git copy

If you are familiar with `git`, are familiar with CLI, and prefer to have the latest copy of this theme without needing to use the ZIP installation method:

1. Backup your profile. This is to ensure that if something horrible goes wrong, you will always have a way to revert back to your previous profile without huge losses.
2. In the terminal, navigate to your Firefox profile, [initialize](https://stackoverflow.com/a/18999726) that path as a `git` repository,
```
$ git init  
```
3. Add this repository as the origin,
```  
$ git remote add origin https://github.com/JibsouX/firefox-proton-anti-nova-theme.git
```
4. Fetch the latest upstream data,
```
$ git fetch origin  
```
5. Set the HEAD or the index to a known state,
```
$ git reset origin/main  
```
6. Set the local branch as main and to track origin,
```
$ git checkout --track origin/main
```
7. Make sure that `git status` reports about changed files.  From there you will need to edit your `.git/info/exclude` to include something like this to [ensure that your local copy only tracks what is part of this repository, without adding new commits](https://stackoverflow.com/a/1753078),
```
lock
.parentlock
*.bin
*.dat
*.db
*.db-shm
*.db-wal
*.ini
*.js
*.json
*.jsonlz4
*.json.lz4
*.json.mozlz4
*.sqlite
*.sqlite-journal
*.sqlite-shm
*.sqlite-wal
*.txt
**/bookmarkbackups/
**/browser-extension-data/
**/crashes/
**/datareporting/
**/extension-dnr/
**/extension-store-menus/
**/extension-store/
**/extensions/
**/gmp-gmpopenh264/
**/gmp-widevinecdm/
**/minidumps/
**/security_state/
**/sessionstore-backups/
**/sessionstore-logs/
**/settings/
**/storage/
**/weave/
**/saved-telemetry-pings/
```
8. Once done, re-run `git status` again so that the contents of this repository, chiefly files in chrome folder appears. Once so you can do something like this,
```
$ while read list ; do git restore "$list" ; done < <(git status | awk '/ed:/ { print $2 }')
```

Now run `git status` again and it should report that your branch is up to date. Whenever upstream changes, you just need to run the following two commands to update it,
```
$ git fetch
$ git merge origin/main
```

#### Optional: Change upstream repository to yours, should you wish to add your own additional theme

Any changes you make will only be made locally, these cannot be shared with this repository. However, you can create your own remote repository so that not only will you have push access to that, you will also have a backup.

You will need to replace `<URL>` with the path of your `git` repository,

```
$ git remote set-url --push origin <URL>  
```

Should you wish to not have any external remote repositories, and to avoid accidental writes, you can use [this](https://stackoverflow.com/questions/7556155/git-set-up-a-fetch-only-remote#comment69588596_7556269),
```
$ git remote set-url --push origin -- --read-only--  
```

## Troubleshooting

- **Icons appear solid black or missing (e.g., menu zoom `+`/`-` buttons in Dark Mode):** Make sure `svg.context-properties.content.enabled` is set to **`true`** in `about:config`, then restart Firefox.
- **Changes don't show up after installing or updating (especially on Windows):** Make sure `toolkit.legacyUserProfileCustomizations.stylesheets` is set to **`true`**, verify you are using the [latest release](https://github.com/JibsouX/firefox-proton-anti-nova-theme/releases), and make sure Firefox fully exited—on Windows, a lingering `firefox.exe` background process can prevent stylesheets from reloading. Instead of rebooting Windows, use **Menu → Exit** (`Ctrl+Shift+Q`), check Task Manager for any remaining `firefox.exe` process, or run `about:support` → **Clear startup cache…**.
- **Brief Nova flash on startup (Windows):** Set `browser.startup.preXulSkeletonUI` to **`false`** in `about:config` (see [Windows Startup Tip](#optional-windows-only-prevent-the-brief-nova-flash-at-startup)).

---

## Updating & Uninstalling

- **To update:** Replace the `chrome/` folder (or the `firefox-proton-anti-nova-theme/` subfolder if using `@import`) with the latest version and restart Firefox. If you don't see changes immediately, clear the startup cache in `about:support` (**Clear startup cache…**).
- **To uninstall:** Delete (or rename) the `chrome/` folder inside your profile directory—or remove the subfolder and `@import` lines—and restart Firefox.

---

## Notes & License

- **Known Limitations on Firefox 162+:** Some elements are rebuilt by Firefox's JavaScript and cannot be reverted through CSS alone—namely the internal layout of the New Tab Focus Timer and Weather widgets, the new Clocks widget, updated `about:privatebrowsing` text strings, the redesigned `about:preferences` DOM layout, and in-page HTML5 video controls / web Picture-in-Picture overlays.
- **Intentional Additions Kept:** The Light/Dark/System mode switcher and theme picker in `about:addons` (styled with Proton corner radii) and Firefox 162's address bar link-type badges (bookmark, history, open/synced tab, and pinned—recolored to Proton blue/cyan) are intentionally kept available.
- Built against Firefox's native Proton design tokens and SVG assets.
- Licensed under the **[Mozilla Public License 2.0 (MPL-2.0)](LICENSE)**.
