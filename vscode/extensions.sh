#!/usr/bin/env bash
# Keep VS Code extensions in step with vscode/extensions.txt.
#   extensions.sh save     installed extensions -> extensions.txt
#   extensions.sh install  extensions.txt -> installed extensions
#   extensions.sh watch    run "save" whenever VS Code's extensions change
#   extensions.sh unwatch  stop doing that
set -euo pipefail

DIR="$(cd "$(dirname "$0")" && pwd)"
LIST="$DIR/extensions.txt"
LABEL="com.sjsteer.dotfiles.vscode-extensions"
PLIST="$HOME/Library/LaunchAgents/$LABEL.plist"

# launchd has a minimal PATH, so fall back to the copy inside the app.
CODE="$(command -v code || echo "/Applications/Visual Studio Code.app/Contents/Resources/app/bin/code")"

save() {
  local found
  found="$("$CODE" --list-extensions | LC_ALL=C sort -f)"
  # An empty list is far more likely a glitch than a choice: keep the old file.
  if [[ -z "$found" ]]; then
    echo "  VS Code reported no extensions: leaving extensions.txt alone"
    return
  fi
  if [[ ! -f "$LIST" || "$found" != "$(cat "$LIST")" ]]; then
    printf '%s\n' "$found" > "$LIST"
    echo "  updated $LIST"
  fi
}

install() {
  local ext args=()
  while IFS= read -r ext || [[ -n "$ext" ]]; do
    [[ -z "$ext" ]] || args+=(--install-extension "$ext")
  done < "$LIST"
  [[ ${#args[@]} -eq 0 ]] || "$CODE" "${args[@]}"
}

unwatch() {
  launchctl bootout "gui/$(id -u)/$LABEL" 2>/dev/null || true
  rm -f "$PLIST"   # otherwise it would come back at the next login
}

watch() {
  unwatch
  mkdir -p "$(dirname "$PLIST")"
  cat > "$PLIST" <<EOF
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>Label</key><string>$LABEL</string>
  <key>ProgramArguments</key>
  <array>
    <string>/bin/bash</string>
    <string>$DIR/extensions.sh</string>
    <string>save</string>
  </array>
  <key>WatchPaths</key>
  <array><string>$HOME/.vscode/extensions/extensions.json</string></array>
</dict>
</plist>
EOF
  launchctl bootstrap "gui/$(id -u)" "$PLIST"
}

case "${1:-}" in
  save|install|watch|unwatch) "$1" ;;
  *) echo "usage: $0 save|install|watch|unwatch" >&2; exit 2 ;;
esac
