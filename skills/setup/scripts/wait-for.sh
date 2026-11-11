#!/bin/zsh
# hello-mac: wait until a condition is true while the user does a manual step.
# Usage: wait-for.sh <clt|brew|gh-auth> [timeout-seconds]
# Run it in the background so the conversation stays responsive.

what=$1; limit=${2:-900}; waited=0
cond() {
  case $what in
    clt)     xcode-select -p >/dev/null 2>&1 ;;
    brew)    [ -x /opt/homebrew/bin/brew ] || [ -x /usr/local/bin/brew ] ;;
    gh-auth) gh auth status >/dev/null 2>&1 ;;
    *)       echo "unknown condition: $what"; exit 2 ;;
  esac
}
until cond; do
  sleep 5; waited=$((waited + 5))
  [ $waited -ge $limit ] && { echo "TIMEOUT after ${limit}s waiting for $what"; exit 1; }
done
[ $what = brew ] && sleep 10   # let the installer finish writing files
echo "READY: $what"
