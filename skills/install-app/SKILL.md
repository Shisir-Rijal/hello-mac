---
name: install-app
description: Install any Mac app or tool by name and get it fully working, including the permissions and first-run steps people usually get stuck on. Use whenever someone asks to install, download or get an app on their Mac ("install Figma", "I need Blender", "get me a good screenshot tool", "what's a Mac alternative to Notepad++", "set up Discord"), asks for app recommendations for a task, or wants a set of apps for a role like design, video, writing or development. Works for non-technical users too.
---

# hello-mac: install-app

Someone wants an app. Make it as easy as asking a friend: find the right thing, install it, and stay until it actually works.

## Flow

1. **Understand the need.** If they named an app, use it. If they described a task ("something to edit PDFs"), suggest 1 to 3 options with a one-line reason each, free options first, and let them pick (AskUserQuestion).
2. **Find the source.** Prefer Homebrew casks: `brew search <name>`, then `brew info --cask <name>`. Read the info: if it says *Deprecated* or names a *Replacement*, tell them and offer the replacement. If there is no cask, check the Mac App Store (`mas search`) or the vendor's official site. Never download installers from mirrors or random sites.
3. **Confirm in one line**: what will be installed, from where, roughly how big if known, and whether it needs an account or payment.
4. **Install**: `brew install --cask <name>`. If Homebrew is missing, offer the setup skill's Homebrew step first (it needs a password hand-off).
5. **First run.** Open it (`open -a "<App>"`) and guide through what follows. Check `references/apps.md` for known post-install steps (permissions, hotkeys, popups). For any permission dialog, use the hand-off pattern from the setup skill: open the right System Settings page, give a short "Your turn" block, verify.
6. **Optional extras**: offer to add it to the Dock (`dockutil --add "/Applications/<App>.app"`, install `dockutil` with brew if needed) or to start it at login, only if it makes sense for that app.
7. **Verify and wrap up**: confirm it launches, mention the one or two things worth knowing (the main shortcut, where settings live).

## Bundles by role

If someone asks "what should I install as a <role>", suggest a short list and let them tick what they want. Starting points (keep it short, ask about their tools first):

- **Design**: Figma (`figma`), Affinity (`affinity`), Blender (`blender`), Inkscape (`inkscape`), a color picker or screenshot tool with measuring (Shottr, `shottr`). Adobe apps install through Creative Cloud (`adobe-creative-cloud`); the user signs in themselves (often via their school or employer).
- **Students / office**: Microsoft Office through the App Store (auto updates), Notion or Obsidian, Zoom or Teams.
- **Communication**: Discord, Slack, Telegram, WhatsApp.
- **AI**: Claude (`claude`), ChatGPT (`chatgpt`), LM Studio (`lm-studio`) for local models.
- **Developers**: hand over to the setup skill.

## Principles

- Paid or subscription apps: say so before installing.
- Don't install background utilities silently; explain that they start at login and use memory.
- If the user only wanted to "try" something, mention how to remove it: `brew uninstall --cask <name>`.
