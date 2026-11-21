# Windows packs

Ready-made bundles, offered like the dev setup: the user ticks packs, then can untick single items inside a pack. Explorer comes first because it is the number one pain for switchers.

Apply every `defaults` change through `scripts/set.sh <pack> ...` so an exact undo file is written to `~/.hello-mac/undo-<pack>.sh`. Restart the affected process once at the end of a pack.

## 1. Explorer pack (Recommended)

"Finder works like File Explorer."

| Item | Commands (via set.sh explorer) |
|---|---|
| List view everywhere | `com.apple.finder FXPreferredViewStyle -string Nlsv` |
| Path bar at the bottom (right click it: Open in Terminal) | `com.apple.finder ShowPathbar -bool true` |
| Status bar (item count, free space) | `com.apple.finder ShowStatusBar -bool true` |
| Folders on top, like Explorer | `com.apple.finder _FXSortFoldersFirst -bool true`, `com.apple.finder _FXSortFoldersFirstOnDesktop -bool true` |
| File extensions always visible, no nag when renaming | `-g AppleShowAllExtensions -bool true`, `com.apple.finder FXEnableExtensionChangeWarning -bool false` |
| New window opens your home folder, not "Recents" | `com.apple.finder NewWindowTarget -string PfHm` |
| Optional, off by default: search looks in the current folder first | `com.apple.finder FXDefaultSearchScope -string SCcf`. Only offer if they complain about search. Mac search is good, and this just hides the "This Mac" scope one click away without solving a real pain. (Feedback from a real switcher.) |
| Full path in the window title | `com.apple.finder _FXShowPosixPathInTitle -bool true` |
| Big Save dialog by default (folder tree, not the tiny one) | `-g NSNavPanelExpandedStateForSaveMode -bool true`, `-g NSNavPanelExpandedStateForSaveMode2 -bool true` |
| No `.DS_Store` junk on USB sticks and network drives (Windows PCs see those files) | `com.apple.desktopservices DSDontWriteUSBStores -bool true`, `com.apple.desktopservices DSDontWriteNetworkStores -bool true` |
| Optional: hidden files always visible (.env, .git) | `com.apple.finder AppleShowAllFiles -bool true`. Ask; many prefer the Cmd+Shift+. toggle. |
| Optional: real Cut (Cmd+X) for files | App Store app "Command X". Otherwise teach Cmd+C then Cmd+Option+V. |

Finish with `killall Finder`, then show the cheat sheet below. It removes more pain than any setting.

### Explorer to Finder cheat sheet

| On Windows | On Mac |
|---|---|
| Enter opens | Enter **renames**. Open with Cmd+O or Cmd+Down |
| Delete key | Cmd+Backspace (to Trash) |
| Ctrl+X, Ctrl+V | Cmd+C, then Cmd+Option+V (moves) |
| Backspace / Alt+Up (parent folder) | Cmd+Up |
| Address bar | Cmd+Shift+G, type or paste a path |
| Preview | Space (Quick Look) |
| F2 rename | Enter |
| Show hidden files | Cmd+Shift+. |
| Properties | Cmd+I |
| New folder | Cmd+Shift+N |
| Tabs | Cmd+T, like a browser |
| Shift+right click "Copy as path" | Right click, hold Option: "Copy ... as Pathname" |

## 2. Windows pack

"Switching and arranging windows like on Windows."
- AltTab (Option+Tab shows every window with previews)
- DockDoor (hover a Dock icon to see its windows, like the taskbar)
- Optional, ask: click the Dock icon of the app in front to put it away, click again to bring it back, like the Windows taskbar. Needs DockDoor: `set.sh windows com.ethanbills.DockDoor shouldHideOnDockItemClick -bool true`, then `killall DockDoor; open -a DockDoor`. Ask whether it should **hide** the app (all windows vanish at once) or **minimize** its windows into the Dock (closest to Windows). The choice lives in DockDoor's settings (Dock click action); hand that click to the user. Verified on DockDoor 1.42.4.
- Double click title bar fills the screen: `-g AppleActionOnDoubleClick -string Fill`
- Rectangle (Ctrl+Option+Enter maximize, Ctrl+Option+Arrows snap)
Permissions hand-offs: see install-app notes.

## 3. Input pack

"Clicking feels natural."
- Tap to click, two-finger tap is right click anywhere
- Light click pressure (`FirstClickThreshold 0` only; lowering `SecondClickThreshold` makes every press a Force Click, which breaks dragging and opens the dictionary)
- Optional, ask: Force Click off, if they never use it (see tweaks.md)
- Optional: LinearMouse if they use a mouse with a scroll wheel

## 4. Screenshot pack

"Win+Shift+S on a Mac."
- Shottr with Option+Shift+S, copy to clipboard and show the editor, save only on Cmd+S
- Built-in screenshots go to `~/Pictures/Screenshots` instead of the desktop

## 5. Calm pack

"Less noise."
- Clean Dock (ask which apps, about 7), no recent apps
- No desktop icons and widgets (warn if they keep files there). Needs `killall WindowManager` to take effect
- Clicking the wallpaper no longer hides all windows
- Optional, ask: a hot corner to show the desktop instantly ("boss key"). Ask which corner, or none. Don't assume one person's choice fits everyone.
- No Quick Note hot corner
- Shorter animations (only the slow ones, see tweaks.md)
