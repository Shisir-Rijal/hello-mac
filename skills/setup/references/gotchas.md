# Gotchas (learned the hard way)

Real problems from real setups. Each one cost a user time or patience.

- **The GitHub "device" code is in the terminal.** People look at their phone. Say it before they open the browser.
- **People expect a window for Homebrew.** It runs in a Terminal window. Open it for them with osascript.
- **Resetting permissions for more apps than needed.** `tccutil reset` on two apps when the user meant one removed a permission they had already granted. Reset only the app in question, and only after asking.
- **Cask deprecated upstream.** Example: the standalone Codex desktop app cask (`codex-app`) is discontinued; Homebrew points to `chatgpt` instead. Always read `brew info --cask` before installing and tell the user about replacements.
- **`mas get` needs sudo.** Plan a hand-off for App Store installs.
- **Keyboard shortcut collisions.** `Cmd+Shift+S` is "Save As" / "Duplicate" in most apps. `Option+Arrow` jumps word by word in text editors. Don't bind global shortcuts there; suggest `Option+Shift+S` for screenshots.
- **Images in Claude Code (terminal).** Paste screenshots with `Ctrl+V`, not `Cmd+V`. Or drag the file into the terminal.
- **Apps that store settings only after first launch** (e.g. Shottr) cannot be preconfigured. Launch them first, then guide.
- **Onboarding popups that keep coming back.** AltTab shows "AltTab is ready" on every launch until `onboardingShortcutUsed` is set: `defaults write com.lwouis.alt-tab-macos onboardingShortcutUsed -bool true`.
- **Login items.** Some apps manage their own start-at-login and remove legacy entries. If an app disappears from the list but still starts, that is fine.
- **Desktop hidden but screenshots saved there.** If the user hides desktop icons, move the screenshot location too.
- **Finding a hidden settings key.** Snapshot `defaults read > before.txt`, let the user flip the switch in System Settings, snapshot again and `diff`. That is how the folder color key was found.
