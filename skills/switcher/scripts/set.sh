#!/bin/zsh
# hello-mac: change one macOS setting and record an exact undo line.
# Usage: set.sh <pack> <domain> <key> <-bool|-int|-float|-string> <value>
#   <domain> may be -g for the global domain.
# Undo file: ~/.hello-mac/undo-<pack>.sh (run it to restore previous values)

pack=$1 domain=$2 key=$3 type=$4 value=$5
[ -z "$value" ] && { echo "usage: set.sh <pack> <domain> <key> <type> <value>"; exit 2; }

undo=~/.hello-mac/undo-$pack.sh
mkdir -p ~/.hello-mac
[ -f $undo ] || printf '#!/bin/zsh\n# Restores settings changed by hello-mac pack "%s"\n' $pack > $undo
chmod +x $undo

if old=$(defaults read $domain $key 2>/dev/null); then
  case $(defaults read-type $domain $key 2>/dev/null) in
    *boolean*) [ "$old" = 1 ] && t="-bool true" || t="-bool false"; line="defaults write $domain $key $t" ;;
    *integer*) line="defaults write $domain $key -int $old" ;;
    *float*)   line="defaults write $domain $key -float $old" ;;
    *)         line="defaults write $domain $key -string ${(q)old}" ;;
  esac
else
  line="defaults delete $domain $key 2>/dev/null"
fi
# keep only the first recorded original value per key
grep -qF " $domain $key " $undo || echo "$line" >> $undo

defaults write $domain $key $type "$value" && echo "set $domain $key = $value"
