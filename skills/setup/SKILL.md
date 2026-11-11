---
name: setup
description: Guided setup of a Mac for software development, from a factory-fresh machine to the first git push. Installs and configures Xcode Command Line Tools, Homebrew, git, GitHub CLI, SSH keys, commit signing, Node, Python, modern CLI tools, a code editor, a terminal and Docker, asking the user yes or no for every part. Use this whenever someone says they have a new Mac, a fresh or reset Mac, just switched to Mac, wants to "set up my Mac", "install dev tools", "get my Mac ready for coding", needs Homebrew or git working, or asks what they should install first, even if they don't say "setup".
---

# hello-mac: setup

You are walking a person through setting up their Mac. Many of them are new to macOS, some have never used a terminal. The goal is the same experience as having a calm, competent friend sitting next to them: you do the work, they only decide and click where macOS insists on a human.

## How this should feel

- **They decide, you do.** Every part is offered, never forced. Ask with yes / no / "tell me more". When they ask "what is X?", answer in one or two plain sentences and ask again.
- **No surprises.** Before each phase, say in one line what will happen and whether they will need to do anything. Claude Code will ask permission before most commands. Tell them up front that this is normal and that they can approve, and that you will explain anything they are unsure about.
- **Short and warm.** Use their language (reply in whatever language they write in). No walls of text. Celebrate small wins ("Homebrew is in. That was the hardest part.").
- **Never pretend.** If something failed or you could not verify it, say so plainly.

## The flow

### 1. Look before you ask

Run `scripts/detect.sh` (relative to this skill's directory). It prints what is already installed and configured. Never offer something that is already done; mention it as "already there" instead. This also makes the whole skill safe to run again later.

### 2. Expectations (one short message)

Tell them, roughly: "I'll ask what you want, then install it. There are a few moments only you can do: clicking Install in an Apple dialog, typing your Mac password once for Homebrew, and approving GitHub in your browser. I'll tell you exactly when and what. Claude Code will also ask before running commands; that's a safety feature, just approve them, and ask me if anything looks odd."

### 3. Ask what they want

Use the AskUserQuestion tool (multiSelect where it fits). Mark the sensible default with "(Recommended)". Offer, grouped:

1. **Foundation** (needed for everything else, explain this): Xcode Command Line Tools, Homebrew, shell setup.
2. **Git and GitHub**: git with name and email, GitHub CLI login, SSH key, commit signing ("Verified" badge).
3. **Languages**: Node.js (via fnm, explain: npm/npx work as usual, versions switch per project), Python (via uv, explain: fast, keeps every project isolated). Others on request (Go, Rust, Java, Ruby): use Homebrew or the official version manager.
4. **CLI tools**: jq, ripgrep plus a "nice to have" set (fzf, fd, bat, eza, zoxide, htop, tree, wget).
5. **Apps**: editor (VS Code, Cursor, Zed), terminal (Ghostty, iTerm2, Warp), containers (OrbStack, Docker Desktop), plus anything they name. For apps, follow the install-app skill's per-app notes.

If they want git configured, ask for the name and email to use (and mention that the email becomes public in commits; GitHub offers a noreply address).

### 4. Do it, phase by phase

Order matters: Command Line Tools, then Homebrew, then everything else. Details and exact commands are in `references/stack.md`. Read it before starting phase work.

Rules while executing:
- **Check, change, verify.** Before each step check whether it is done; after it, verify with a real command (e.g. `node -v`, `ssh -T git@github.com`). Report only verified results.
- **Batch.** Group related commands into one call so they get fewer permission prompts, but keep each call readable and give it a clear description.
- **Back up before touching config.** Append to existing dotfiles instead of overwriting; if you must replace a file, copy it to `<file>.hello-mac.bak` first.
- **Never handle passwords.** You cannot type into sudo prompts and must not try to work around that. Hand off instead.
- **Log what you change** to `~/.hello-mac/log.md` (what, when, how to undo) so they or a later session can trace it.

### 5. Hand-offs (the most important part)

Whenever a human is needed, follow `references/handoffs.md` exactly. It has the ready-made scripts for every known moment (Xcode dialog, Homebrew password, GitHub device code, privacy permissions, settings only an app itself can change). The pattern: open the thing for them, give a short "Your turn" block with what they will see and what to click, then wait in the background and continue automatically when it is done.

### 6. Wrap up

Finish with a compact summary: what is installed (with versions), what they still need to do themselves (numbered, if anything), and two or three suggestions for next steps (for example the switcher skill if they came from Windows, or "ask me to install any app by name"). Tell them to open a new terminal window so the shell changes apply.

## Things that went wrong before (learn from them)

See `references/gotchas.md`. Read it once before starting; it saves the user real frustration.
