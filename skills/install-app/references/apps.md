# Post-install notes per app

Only what is not obvious. Add entries as you learn them.

| App | Cask | After install |
|---|---|---|
| AltTab | `alt-tab` | Needs Accessibility and Screen Recording (for window thumbnails). Shortcut is Option+Tab by default. Its "AltTab is ready" popup can reappear on every launch: `defaults write com.lwouis.alt-tab-macos onboardingShortcutUsed -bool true`, then relaunch. Manages its own start-at-login. |
| DockDoor | `dockdoor` | Window previews when hovering Dock icons. Without Screen Recording it silently falls back to a list of window titles (`disableImagePreview = 1`). After granting, set `defaults write com.ethanbills.DockDoor disableImagePreview -bool false` and relaunch. |
| Rectangle | `rectangle` | Needs Accessibility. Ctrl+Option+Enter maximizes, Ctrl+Option+Arrows snap halves. |
| Shottr | `shottr` | Needs Screen Recording. Preferences exist only after first launch; set the area hotkey (suggest Option+Shift+S) and "copy to clipboard + show window" in its own settings. |
| Raycast | `raycast` | Hotkeys and clipboard history are set inside Raycast, not scriptable. |
| OrbStack | `orbstack` | Launch once to finish setup, then `docker version` works. Adds lines to `~/.zprofile` and `~/.ssh/config` (fine). |
| LM Studio | `lm-studio` | Adds itself to login items and puts `lms` CLI in PATH. Ask if they want it at login (uses memory). |
| VS Code | `visual-studio-code` | `code` CLI is linked. Offer extensions for their languages. |
| ChatGPT / Codex | `chatgpt` | The standalone Codex app cask (`codex-app`) is deprecated; Codex lives in ChatGPT. CLI: `brew install codex`. |
| Microsoft Office | (App Store) | Word 462054704, Excel 462058435, PowerPoint 462062816. `mas get` needs sudo, so hand off. Users sign in with school or work accounts for licenses. |
| Adobe apps | `adobe-creative-cloud` | Install Creative Cloud, user signs in and installs Photoshop etc. from there. |
