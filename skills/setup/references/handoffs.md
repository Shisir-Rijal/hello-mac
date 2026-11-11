# Hand-offs: when the human has to act

macOS deliberately keeps some actions away from automation: installer dialogs, passwords, privacy permissions. These moments are where people get lost ("where is the code?", "nothing happens", "I can't find it in the list"). Handle every one of them with the same pattern.

## The pattern

1. **Prepare.** Open the dialog, window or settings page for them whenever possible. Never make them hunt.
2. **"Your turn" block.** Short, scannable, in their language:
   ```
   👉 Your turn: <one-line goal>
   1. <what you will see>
   2. <what to click or type>
   3. <how you know it worked>
   If it looks different or nothing appears: <fallback>.
   ```
   Add one sentence on *why* it is safe when it involves passwords or permissions.
3. **Wait for them, don't make them report back.** If you can detect completion, start `scripts/wait-for.sh <condition>` in the background and continue automatically. Otherwise ask them to say "done".
4. **Verify**, then confirm in one line and move on.

## Known moments

### Xcode Command Line Tools dialog
- Run `xcode-select --install`. A system dialog appears.
- Your turn: click **Install**, then **Agree**. Takes 2 to 10 minutes.
- Wait: `wait-for.sh clt 1200`.
- If no dialog appears: it may be behind other windows, or an install is already running. Check `xcode-select -p`. Last resort: System Settings, General, Software Update.

### Homebrew password (sudo)
You cannot type passwords. Do not try `sudo -S`, askpass helpers or similar tricks; just hand off.
- Check `sudo -n true`. If it fails, open Terminal with the installer already running:
  ```
  osascript -e 'tell application "Terminal" to activate' -e 'tell application "Terminal" to do script "/bin/bash -c \"$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)\""'
  ```
- Your turn: a Terminal window is in front. Type your Mac login password when it says `Password:` (nothing shows while typing, that is normal), press Enter. Press Enter again when it says "Press RETURN to continue". Wait for "Installation successful!".
- Explain why: Homebrew needs to create its folder once, macOS requires your password for that, and Claude never sees it.
- Wait: `wait-for.sh brew 900`.
- People often expect a new graphical window. Say clearly that it happens in a Terminal window.

### GitHub login (device code)
- Ask them to type `! gh auth login` into the Claude Code prompt (the `!` runs it right here). Choices: GitHub.com, HTTPS or SSH, Login with a web browser.
- Your turn: the code **is printed in the terminal**, format `ABCD-1234`. Copy it into the browser page that opens, then click Authorize.
- Common confusion: "enter the code displayed on your device" makes people look at their phone. Pre-empt it: "The 'device' is this terminal, not your phone."
- Safety line: only ever enter a code that your own terminal just showed you.
- Extra scopes later need the same dance: `! gh auth refresh -h github.com -s admin:public_key` (upload SSH key), `-s admin:ssh_signing_key` (signing key). Request both in one go if you know you will need them: `-s admin:public_key,admin:ssh_signing_key`.

### Privacy permissions (Accessibility, Screen Recording)
Tools like AltTab, DockDoor, Rectangle and screenshot apps need them.
- Open the right page directly:
  - Accessibility: `open "x-apple.systempreferences:com.apple.preference.security?Privacy_Accessibility"`
  - Screen Recording: `open "x-apple.systempreferences:com.apple.preference.security?Privacy_ScreenCapture"`
- Your turn: switch on the toggle next to the app. If macOS offers "Quit and Reopen", accept.
- If the app is **not in the list**: click **+** below the list, authenticate, pick the app in Applications.
- Verify where possible (relaunch the app; some apps write their permission state to their defaults domain).
- To re-trigger a permission prompt you may reset it, but **only for that one app**: `tccutil reset ScreenCapture <bundle-id>`. Never reset several apps at once; it silently removes permissions the user already granted.

### Settings only the app itself can change
Some apps keep hotkeys or preferences in private storage (Raycast, Shottr before first launch). Don't pretend you set them. Give a 3-step click path instead and offer to verify afterwards.

### App Store installs
`mas get <id>` needs sudo. Offer two paths: they run `sudo mas get <ids>` in a terminal themselves, or you open `macappstore://apps.apple.com/app/id<id>` and they click Get.

### Default browser
Use a tiny Swift script with `NSWorkspace.shared.setDefaultApplication(at:toOpenURLsWithScheme:)` for `http`. macOS shows a confirmation dialog: Your turn, click "Use <Browser>".
