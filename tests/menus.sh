#!/usr/bin/env bash
# tests/menus.sh: opens every item of every menu and checks that a page comes up and that the manual closes normally.
# `dialog` is played by a stand-in that chooses from a list, so the test needs no screen.
# Usage: bash tests/menus.sh

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
T=$(mktemp -d); trap 'rm -rf "$T"' EXIT; mkdir "$T/bin"
cat > "$T/bin/dialog" <<'SH'
#!/usr/bin/env bash
while [[ $# -gt 0 ]]; do
  case "$1" in --textbox) echo page >> "$T/log"; cat "$2" >> "$T/pages"; exit 0 ;; --menu|--inputbox) menu=1 ;; esac; shift
done
[[ -n "$menu" ]] || exit 1
read -r next < "$T/choices" || exit 1            # no choice left: Esc
sed -i.old 1d "$T/choices"; echo "$next" >&2
SH
for p in xclip xsel pbcopy; do printf '#!/bin/sh\ncat > /dev/null\n' > "$T/bin/$p"; done
chmod +x "$T/bin/"*; export T

FAILED=0; OPENED=0
# open <choices from the main menu down>: Esc is pressed when they run out
open() {
  : > "$T/log"; printf '%s\n' "$@" > "$T/choices"
  OUT=$(PATH="$T/bin:$PATH" TERM=xterm bash "$ROOT/field-manual.sh" 2>&1 < /dev/null); CODE=$?
  [[ $CODE -eq 0 ]] || { FAILED=$((FAILED+1)); echo "FAILED  $*: ended with code $CODE: $(tail -1 <<< "$OUT")"; }
  PAGES=$(wc -l < "$T/log")
}
# how many items a file of menus holds in its first menu
items() { awk '/--menu/ {m=1} m && /^ *"[0-9]+" +"/ {n++} m && /3>&1/ {print n+0; exit}' "$1"; }

for team in 1:blue 2:red; do
  for ((i=1; i<=$(items "$ROOT/modules/${team#*:}/menu.sh"); i++)); do
    page=0
    for j in 1 2 3 4 5 6 7 8 9 10; do
      open "${team%:*}" "$i" "$j"; page=$((page + PAGES)); [[ $PAGES -gt 0 && $CODE -eq 0 ]] && OPENED=$((OPENED+1))
    done
    [[ $page -gt 0 ]] || { FAILED=$((FAILED+1)); echo "FAILED  ${team#*:} menu, item $i: no page came up"; }
  done
done
for i in 1 2 3 4 5 6; do open 5 "$i"; [[ $PAGES -gt 0 ]] || { FAILED=$((FAILED+1)); echo "FAILED  ports, item $i: no page came up"; }; done
open 3 nmap 1; [[ $PAGES -gt 0 ]] || { FAILED=$((FAILED+1)); echo "FAILED  search for nmap: no page came up"; }
# text of the pages that the shell could take for its own
for text in '$env:TEMP' '{$_.Status' '{$_.EventId' 'FILE:`tty`'; do grep -qF -- "$text" "$T/pages" || { FAILED=$((FAILED+1)); echo "FAILED  $text is not shown as written"; }; done

echo "$OPENED walks reached a page, $FAILED failed"
[[ $FAILED -eq 0 ]]
