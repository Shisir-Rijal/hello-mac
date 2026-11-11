#!/bin/zsh
# hello-mac: export defaults domains before changing them.
# Usage: backup.sh [domain ...]   (default: the domains switcher touches)

domains=(${@:-NSGlobalDomain com.apple.dock com.apple.finder com.apple.WindowManager com.apple.screencapture com.apple.AppleMultitouchTrackpad com.apple.driver.AppleBluetoothMultitouch.trackpad})
dir=~/.hello-mac/backups/$(date +%Y%m%d-%H%M%S)
mkdir -p $dir
for d in $domains; do
  defaults export $d "$dir/$d.plist" 2>/dev/null && echo "saved $d"
done
echo "Backup: $dir"
echo "Restore one domain: defaults import <domain> $dir/<domain>.plist, then killall Dock Finder"
