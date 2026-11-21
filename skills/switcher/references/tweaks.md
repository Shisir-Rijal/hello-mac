# Tweaks catalog

Grouped by the problem people describe. "Verified" means tested on macOS 26 (Tahoe). `-g` is the global domain.

## Input

| Problem | Do | Undo | Notes |
|---|---|---|---|
| "I have to press hard to click / right click is awkward" | Tap to click: `defaults write com.apple.AppleMultitouchTrackpad Clicking -bool true`, same for `com.apple.driver.AppleBluetoothMultitouch.trackpad`, `defaults write -g com.apple.mouse.tapBehavior -int 1`, `defaults -currentHost write -g com.apple.mouse.tapBehavior -int 1`. Light click: `defaults write com.apple.AppleMultitouchTrackpad FirstClickThreshold -int 0`. Never lower `SecondClickThreshold` (the Force Click level) | set `Clicking` false, delete `FirstClickThreshold` | Two-finger tap is then right click anywhere. May need logout. Verified. |
| "Dragging breaks / clicking text opens the dictionary" | Force Click is firing on normal presses. Turn it off: `defaults write -g com.apple.trackpad.forceClick -bool false`, `defaults write com.apple.AppleMultitouchTrackpad ForceSuppressed -bool true`. Also delete `SecondClickThreshold` if it was set to 0 | set both back (`true` / `false`) | A real switcher hit this after `SecondClickThreshold 0`: every press became a Force Click. Most reliable: flip "Force Click and haptic feedback" off in System Settings, Trackpad; applies instantly. Dictionary stays on right click, Look Up, or Ctrl+Cmd+D. |
| "Mouse scrolls the wrong way" | Install LinearMouse (`linearmouse`) to reverse only the mouse | uninstall | System setting flips trackpad too. Most people like natural scrolling on the trackpad. |

## Windows

| Problem | Do | Undo | Notes |
|---|---|---|---|
| "Alt+Tab shows apps, not windows" | AltTab (`alt-tab`), Option+Tab | uninstall | Permissions + onboarding fix, see install-app notes. |
| "I want taskbar-like previews" | DockDoor (`dockdoor`) | uninstall | Needs Screen Recording. |
| "Clicking the app in the Dock doesn't minimize it like the taskbar" | Needs DockDoor: `defaults write com.ethanbills.DockDoor shouldHideOnDockItemClick -bool true`, restart DockDoor. Ask: hide or minimize (DockDoor settings, Dock click action) | `defaults delete com.ethanbills.DockDoor shouldHideOnDockItemClick` | Verified on DockDoor 1.42.4. Without tools: Cmd+H hides, Cmd+M minimizes, Option+click another Dock icon hides the current app. |
| "Double click on title bar minimizes" | `defaults write -g AppleActionOnDoubleClick -string Fill` | `defaults delete -g AppleActionOnDoubleClick` | Verified. |
| "Windows open too small" | Explain: apps remember size, maximize once. Shortcut via Rectangle Ctrl+Option+Enter or double click title bar | | Auto-maximize every window needs Hammerspoon; only if they insist. |
| "Snap windows like Win+Arrow" | Built in: Fn+Ctrl+Arrows, or Rectangle | | Don't remap to Option+Arrows (breaks word jumping). |

## Finder

| Problem | Do | Undo |
|---|---|---|
| "Feels nothing like Explorer" | `defaults write com.apple.finder FXPreferredViewStyle -string Nlsv`, `ShowPathbar -bool true`, `ShowStatusBar -bool true`, `_FXSortFoldersFirst -bool true`, `NewWindowTarget -string PfHm`; `killall Finder` | delete the keys |
| "I can't see file extensions" | `defaults write -g AppleShowAllExtensions -bool true`, `defaults write com.apple.finder FXEnableExtensionChangeWarning -bool false` | delete |
| "Hidden files (.env, .git)" | Shortcut Cmd+Shift+. toggles. Permanent: `defaults write com.apple.finder AppleShowAllFiles -bool true` | delete |
| "No cut and paste for files" | Cmd+C then Cmd+Option+V moves. Or Command X from the App Store. | |

## Screenshots

| Problem | Do | Notes |
|---|---|---|
| "I want Win+Shift+S" | Shottr (`shottr`), hotkey Option+Shift+S, copy to clipboard + show window, save only on Cmd+S | Not Cmd+Shift+S (collides with Save As). Built-in alternative: Cmd+Shift+4 with the floating thumbnail (right click it for options). |
| "Screenshots clutter my desktop" | `mkdir -p ~/Pictures/Screenshots && defaults write com.apple.screencapture location -string "$HOME/Pictures/Screenshots" && killall SystemUIServer` | Undo: delete key. |

## Dock and desktop

| Problem | Do | Notes |
|---|---|---|
| "The Dock is cluttered" | `brew install dockutil`, backup with `defaults export com.apple.dock`, `dockutil --remove all --no-restart`, add their chosen apps, `killall Dock`. `defaults write com.apple.dock show-recents -bool false` | Ask which apps; "radical" means about 7. Small spacers: `dockutil --add '' --type small-spacer --section apps`. |
| "Dock too big / small" | `defaults write com.apple.dock tilesize -int 54` | Default 48. 40 felt too small for one user. |
| "Desktop full of icons and widgets" | `defaults write com.apple.WindowManager StandardHideDesktopIcons -bool true`, `StandardHideWidgets -bool true`, then **`killall WindowManager`** | Without restarting WindowManager nothing changes (a real user found their desktop still full two days later). By design, hidden icons and widgets reappear whenever the desktop is revealed (hot corner, Show Desktop); tell users so they don't think it failed. Tahoe also writes `HideDesktop` in the same domain when toggled in Settings. Warn if they store files on the desktop. Move screenshots too. Verified. |
| "Clicking the wallpaper hides all my windows" | `defaults write com.apple.WindowManager EnableStandardClickToShowDesktop -bool false; killall WindowManager` | Pair it with a hot corner so they still have a fast way to clear the screen. Verified. |
| "I need to hide everything fast" (boss key) | Hot corner: `defaults write com.apple.dock wvous-tr-corner -int 4; defaults write com.apple.dock wvous-tr-modifier -int 0; killall Dock` | 4 = Desktop. Corners: tl, tr, bl, br. Other values: 2 Mission Control, 5 screen saver, 10 sleep display, 13 lock screen, 14 Quick Note. |
| "Quick Note pops up in the corner" | `defaults write com.apple.dock wvous-br-corner -int 1; killall Dock` | 1 = no action. |

## Look

| Want | Do | Notes |
|---|---|---|
| Dark icons | `defaults write -g AppleIconAppearanceTheme -string RegularDark; killall Dock` | Tahoe. Alternatives ClearDark, TintedDark. If it does not apply, System Settings, Appearance. |
| Dock and menu bar look the same over every app (Liquid Glass "Tinted") | `defaults write -g NSGlassDiffusionSetting -int 1` | Tahoe 26.1+. Found via defaults diff; may need logout or set it in Appearance settings. 0 = Clear. |
| "There is an ugly dark strip under my windows" | Usually the wallpaper showing between maximized windows and the Dock. Fix: Dock auto-hide, instant: `com.apple.dock autohide -bool true`, `autohide-delay -float 0`, `autohide-time-modifier -float 0.25`; `killall Dock` | Then windows reach the bottom edge. Ask first; some people want the Dock always visible. |
| Yellow folders like Windows | `defaults write -g AppleIconAppearanceTintColor -string Yellow` | Tahoe. Found via defaults diff; may need Finder relaunch. |

## Animations (only the slow ones)

| Animation | Do | Undo |
|---|---|---|
| Window open zoom | `defaults write -g NSAutomaticWindowAnimationsEnabled -bool false` | delete |
| Sheets / dialogs | `defaults write -g NSWindowResizeTime -float 0.1` | delete |
| Quick Look | `defaults write -g QLPanelAnimationDuration -float 0` | delete |
| Mission Control | `defaults write com.apple.dock expose-animation-duration -float 0.15` | delete (unverified on Tahoe) |
| Minimize | `defaults write com.apple.dock mineffect -string scale` | delete |
| Finder info windows | `defaults write com.apple.finder DisableAllAnimations -bool true` | delete |

Switching desktops (Spaces) cannot be sped up on Tahoe. Reduce Motion (Accessibility) turns the slide into a fade, which some find faster.
