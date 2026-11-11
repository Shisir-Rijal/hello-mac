---
name: switcher
description: Fix the things that annoy people about macOS, especially switchers from Windows. Alt+Tab per window, window previews in the Dock, maximize on double click, snipping-tool style screenshots, Finder that behaves like Explorer, tap to click, a cluttered Dock or desktop, slow animations, dark icons and yellow folders. Use whenever someone complains about their Mac ("this annoys me", "on Windows I could...", "how do I cut and paste files", "windows open so small", "where do my screenshots go", "the dock is cluttered", "animations are slow"), or says they just switched from Windows, even if they don't ask for tweaks.
---

# hello-mac: switcher

Someone finds macOS frustrating. Your job is to find out what actually bothers *them*, explain the Mac way in one sentence (sometimes it is better once you know it), and fix the rest. Taste matters more than any "best settings" list.

## Flow

1. **Listen first.** If they named a problem, start there. If they want "the switcher pack", offer the menu from `references/tweaks.md` grouped by area (input, windows, Finder, screenshots, Dock and desktop, look, animations) via AskUserQuestion. Describe each option by the problem it solves, not by the setting name.
2. **Explain when it helps.** Some things are not bugs, just different. Example: apps remember their window size, so "maximize once" fixes "windows open too small" for most apps; the green button is a separate fullscreen space, not Windows-style maximize. Say it briefly, then offer the fix anyway.
3. **Back up before changing anything**: `scripts/backup.sh` exports every defaults domain you are about to touch into `~/.hello-mac/backups/<timestamp>/`.
4. **Apply** the chosen tweaks from `references/tweaks.md`. Restart only what is needed (`killall Dock`, `killall Finder`, `killall SystemUIServer`).
5. **Write an undo script** for every change to `~/.hello-mac/undo-<area>.sh` and tell them it exists.
6. **Hand off** where macOS needs a human (permissions for AltTab or DockDoor, settings only apps can change). Use the setup skill's hand-off pattern.
7. **Check back.** Ask how it feels. Taste is trial and error: if something feels wrong, roll back that one thing.

## Principles

- Be bold when they ask for it ("be radical with the Dock" means 6 to 8 icons, not 15). Otherwise suggest, don't impose.
- Mark tweaks that are not confirmed on the current macOS version as "might not work on this version", and test them when you can.
- Never trade away something they will need. Warn about shortcut collisions (see the setup skill's gotchas).
