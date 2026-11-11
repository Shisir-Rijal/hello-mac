#!/bin/zsh
# hello-mac: print what is already installed and configured.
# Read-only. Safe to run any time.

[ -x /opt/homebrew/bin/brew ] && eval "$(/opt/homebrew/bin/brew shellenv)"
[ -x /usr/local/bin/brew ] && eval "$(/usr/local/bin/brew shellenv)"
command -v fnm >/dev/null 2>&1 && eval "$(fnm env --shell zsh)"

ok()   { printf "  [x] %-22s %s\n" "$1" "$2"; }
no()   { printf "  [ ] %-22s %s\n" "$1" "$2"; }
check(){ if command -v "$2" >/dev/null 2>&1; then ok "$1" "$(${=3} 2>/dev/null | head -1)"; else no "$1"; fi; }

echo "System"
echo "  macOS $(sw_vers -productVersion), $(uname -m), $(sysctl -n machdep.cpu.brand_string 2>/dev/null)"
echo "  RAM $(( $(sysctl -n hw.memsize) / 1073741824 )) GB, free disk $(df -h / | awk 'NR==2{print $4}')"
fdesetup status 2>/dev/null | sed 's/^/  /'

echo "Foundation"
if xcode-select -p >/dev/null 2>&1; then ok "Command Line Tools" "$(xcode-select -p)"; else no "Command Line Tools"; fi
check "Homebrew" brew "brew --version"
[ -f ~/.zprofile ] && grep -q "brew shellenv" ~/.zprofile && ok "brew in PATH" "~/.zprofile" || no "brew in PATH"

echo "Git and GitHub"
if git --version >/dev/null 2>&1 && xcode-select -p >/dev/null 2>&1; then ok "git" "$(git --version)"; else no "git"; fi
n=$(git config --global user.name 2>/dev/null); e=$(git config --global user.email 2>/dev/null)
[ -n "$n" ] && ok "git identity" "$n <$e>" || no "git identity"
check "GitHub CLI" gh "gh --version"
if command -v gh >/dev/null && gh auth status >/dev/null 2>&1; then ok "gh logged in" "$(gh api user --jq .login 2>/dev/null)"; else no "gh logged in"; fi
ls ~/.ssh/id_ed25519.pub >/dev/null 2>&1 && ok "SSH key" "~/.ssh/id_ed25519" || no "SSH key"
[ "$(git config --global commit.gpgsign 2>/dev/null)" = "true" ] && ok "commit signing" "$(git config --global gpg.format)" || no "commit signing"

echo "Languages"
check "fnm" fnm "fnm --version"
check "node" node "node -v"
check "uv" uv "uv --version"
command -v uv >/dev/null && uv python list --only-installed 2>/dev/null | awk '{print $1}' | sort -u | sed 's/^/  [x] python                 /'

echo "CLI tools"
for t in jq rg fzf fd bat eza zoxide htop tree wget; do
  command -v $t >/dev/null 2>&1 && printf "  [x] %s\n" $t || printf "  [ ] %s\n" $t
done

echo "Apps"
for a in "Visual Studio Code" Cursor Zed Ghostty iTerm Warp OrbStack Docker "Google Chrome" Claude ChatGPT; do
  [ -d "/Applications/$a.app" ] && printf "  [x] %s\n" "$a" || printf "  [ ] %s\n" "$a"
done
