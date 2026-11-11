<div align="center">

# hello-mac 👋

**Unbox a Mac. Install Claude. Say hello.**
Claude sets up the rest while you answer yes or no.

<!-- DEMO: replace with the real recording, see docs/demo-plan.md -->
<img src="docs/assets/demo.gif" alt="hello-mac setting up a factory-fresh Mac" width="720">

</div>

---

You just got a new Mac. You installed Chrome, then Claude. Now what?

Normally: 30 browser tabs, five YouTube tutorials, copy-pasting commands you don't understand, and a weekend gone. With hello-mac you tell Claude what you do, and it does the setup with you. It asks before every step, explains what it's doing in plain words, and tells you exactly when it needs you (that one password, that one checkbox).

I'm a CS and design student who just switched from Windows. I set up my own Mac this way in one evening and thought: everyone should get this.

## What it does

| Just say | What happens |
|---|---|
| *"Set up my Mac for coding"* | Command Line Tools, Homebrew, git, GitHub login, SSH key, signed commits, Node, Python, modern CLI tools, editor, terminal, Docker. You pick, Claude installs and verifies. |
| *"Install Figma and Blender"* | Finds the right app, installs it, walks you through the permission popups. Works for designers, students, anyone. |
| *"I just switched from Windows"* | The Windows packs, ticked like a menu. **Explorer pack** first (list view, path bar, file extensions, folders on top, search in current folder, a big Save dialog, no `.DS_Store` junk on USB sticks, plus a cheat sheet), then Windows, Input, Screenshot and Calm packs. One undo file per pack. |
| *"On Windows I could Alt+Tab between windows"* | Fixes the stuff that drives switchers crazy: window switching, Dock previews, screenshots like Win+Shift+S, Finder like Explorer, a clean Dock, snappier animations. Every change has an undo. |

## Install

1. Install [Claude Code](https://claude.com/claude-code) (terminal or desktop app).
2. In Claude Code:
   ```
   /plugin marketplace add Shisir-Rijal/hello-mac
   /plugin install hello-mac@hello-mac
   ```
3. Say *"hello, I just got a new Mac"*.

That's it. No config files, no flags.

## How it feels

```
You:     hey, new mac, I want to code. no idea where to start
Claude:  Nice! Quick look at what's already there... nothing yet, perfect.
         I'll ask what you need, then install it. Three moments need you:
         one Apple dialog, your Mac password once, one GitHub approval.
         I'll tell you exactly when.
         [ ] Node.js   [ ] Python   [ ] Docker   [ ] VS Code   ...
You:     node, python, vs code
Claude:  👉 Your turn: a dialog just opened. Click "Install", then "Agree".
         I'll continue automatically when it's done.
         ...
Claude:  Done. Node 24, Python 3.12, VS Code with 6 extensions.
         `ssh -T git@github.com` says hi to you. Open a new terminal tab and you're set.
```

## Why you can trust it

- **You approve everything.** Claude Code asks before each command; hello-mac explains what's coming before it asks.
- **Never touches your passwords.** When macOS needs your password, you type it yourself.
- **Looks before it acts.** Already installed? Skipped. Run it again anytime.
- **Undo for every tweak.** Backups and undo scripts land in `~/.hello-mac/`.
- **Plain shell commands.** No magic binary. Read every skill in [`skills/`](skills/).

## Skills inside

- [`setup`](skills/setup/SKILL.md): the guided developer setup
- [`install-app`](skills/install-app/SKILL.md): any app, by name or by need
- [`switcher`](skills/switcher/SKILL.md): fixes for people coming from Windows

## Contributing

Found an app that needs a special first-run step? A tweak that works on the newest macOS? A gotcha that cost you an hour? Add it to the matching `references/*.md` file and open a PR. Small, real-world fixes are the most valuable contributions.

## License

MIT
