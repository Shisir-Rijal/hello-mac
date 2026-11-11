# The stack: exact steps

Each block: check, install, verify. Commands assume Apple Silicon (`/opt/homebrew`); on Intel Macs Homebrew lives in `/usr/local`.

In every new shell call, load Homebrew first: `eval "$(/opt/homebrew/bin/brew shellenv)"`.

## Foundation

**Command Line Tools**: check `xcode-select -p`. Install `xcode-select --install` (hand-off). Verify `xcode-select -p`.

**Homebrew**: check `command -v brew`. Install via hand-off (needs password). Then:
```
grep -q 'brew shellenv' ~/.zprofile 2>/dev/null || echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> ~/.zprofile
```
Verify `brew --version`.

## Shell (~/.zshrc)

Append, don't overwrite. Only add lines for tools they chose:
```
# hello-mac
eval "$(fnm env --use-on-cd --version-file-strategy=recursive --shell zsh)"   # node versions per project
eval "$(zoxide init zsh)"                                                     # "z project" jumps to folders
source <(fzf --zsh)                                                           # Ctrl+R history search
autoload -Uz compinit && compinit
alias ll="eza -la --git"
HISTSIZE=50000; SAVEHIST=50000; setopt SHARE_HISTORY HIST_IGNORE_DUPS
```
Testing with `zsh -ic` prints harmless `zle` warnings (no TTY); ignore them.
Ask before aliasing `ls` or `cat` to eza/bat; some people find that confusing.

## Git

```
git config --global user.name "<name>"
git config --global user.email "<email>"
git config --global init.defaultBranch main
git config --global pull.rebase true
git config --global push.autoSetupRemote true
git config --global fetch.prune true
git config --global core.excludesfile ~/.gitignore_global
printf '.DS_Store\n.env\n.env.local\n.venv/\nnode_modules/\n__pycache__/\n' >> ~/.gitignore_global
```
Set `core.editor "code --wait"` only if they use VS Code.

## GitHub CLI, SSH, signing

```
brew install gh
```
Login is a hand-off (device code). Then:
```
[ -f ~/.ssh/id_ed25519 ] || ssh-keygen -t ed25519 -C "<email>" -f ~/.ssh/id_ed25519 -N ""
```
Mention: no passphrase is acceptable when FileVault is on (check `fdesetup status`); they can add one later with `ssh-keygen -p -f ~/.ssh/id_ed25519`.

`~/.ssh/config` (append):
```
Host github.com
  HostName github.com
  User git
  IdentityFile ~/.ssh/id_ed25519
  AddKeysToAgent yes
  UseKeychain yes
```
Add GitHub's host key and **verify the fingerprint** equals `SHA256:+DiY3wvvV6TuJJhbpZisF/zLDA0zPMSvHdkr4UvCOqU`:
```
ssh-keyscan -t ed25519 github.com >> ~/.ssh/known_hosts && ssh-keygen -lf ~/.ssh/known_hosts | grep github
```
Upload (needs scope `admin:public_key`, see hand-offs): `gh ssh-key add ~/.ssh/id_ed25519.pub --title "<Mac name>" --type authentication`, then `gh config set git_protocol ssh -h github.com`, `ssh-add --apple-use-keychain ~/.ssh/id_ed25519`. Verify `ssh -T git@github.com` prints "successfully authenticated".

Signing (scope `admin:ssh_signing_key`):
```
git config --global gpg.format ssh
git config --global user.signingkey ~/.ssh/id_ed25519.pub
git config --global commit.gpgsign true
git config --global tag.gpgsign true
echo "<email> $(cat ~/.ssh/id_ed25519.pub)" >> ~/.ssh/allowed_signers
git config --global gpg.ssh.allowedSignersFile ~/.ssh/allowed_signers
gh ssh-key add ~/.ssh/id_ed25519.pub --title "<Mac name> signing" --type signing
```
The commit email must be a verified email on their GitHub account, or the badge shows "Unverified".

## Node (fnm)

`brew install fnm`, then `eval "$(fnm env --shell zsh)" && fnm install --lts && fnm default lts-latest`. Verify `node -v && npm -v`. Explain: npm, npx and `npm run dev` work exactly as on Windows.

## Python (uv)

`brew install uv`, then `uv python install 3.12 --default` (or the version they want). Verify `python3 --version`.
Never `pip install` into a global interpreter. Each project gets its own environment (`uv init`, `uv add`). Command line tools go in their own isolated env with `uv tool install <tool>`.

## CLI tools

`brew install jq ripgrep` and, if wanted, `fzf fd bat eza zoxide htop tree wget`.

## Apps (casks)

`brew install --cask <name>`. Verify the cask name first with `brew info --cask <name>` because names change and casks get deprecated (read the "Deprecated" line!). Common: `visual-studio-code`, `cursor`, `zed`, `ghostty`, `iterm2`, `warp`, `orbstack`, `docker-desktop`.

VS Code CLI `code` is linked by the cask. Offer extensions by stack (Python: `ms-python.python charliermarsh.ruff`; Web: `dbaeumer.vscode-eslint esbenp.prettier-vscode`; Git: `eamodio.gitlens`; Docker: `ms-azuretools.vscode-containers`), install with `code --install-extension <id>`.

OrbStack: after first launch, verify `docker version`.
