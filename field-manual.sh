#!/usr/bin/env bash
# Field Manual: a command reference for blue and red teams, in the terminal
# Author: Ali AlEnezi <Site@hotmail.com>, https://github.com/SiteQ8/field-manual, MIT license
# The commands come from "Blue Team Field Manual (BTFM)" by Alan White and Ben Clark
# and "Red Team Field Manual v2 (RTFM)" by Ben Clark and Nick Downer. See NOTICE.md.

set -euo pipefail
IFS=$'\n\t'

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
export SCRIPT_DIR
export LIB_DIR="$SCRIPT_DIR/lib"
export MOD_DIR="$SCRIPT_DIR/modules"
export VERSION="1.0.0"

source "$LIB_DIR/colors.sh"
source "$LIB_DIR/ui.sh"
source "$LIB_DIR/search.sh"

# What it needs
check_deps() {
    local missing=()
    command -v dialog &>/dev/null || missing+=("dialog")
    command -v bash   &>/dev/null || missing+=("bash")
    if [[ ${#missing[@]} -gt 0 ]]; then
        echo -e "${RED}Missing: ${missing[*]}${NC}"
        echo -e "Install it first, for example: ${YLW}sudo apt install ${missing[*]}${NC}"
        exit 1
    fi
    # A page is copied with one of these. Without them there is no offer to copy.
    if   command -v xclip  &>/dev/null; then CLIP_CMD="xclip -selection clipboard"
    elif command -v xsel   &>/dev/null; then CLIP_CMD="xsel --clipboard --input"
    elif command -v pbcopy &>/dev/null; then CLIP_CMD="pbcopy"
    else                                     CLIP_CMD=""
    fi
    export CLIP_CMD
}

main_menu() {
    while true; do
        local choice
        choice=$(dialog \
            --clear \
            --backtitle "$(backtitle)" \
            --title " Field Manual " \
            --menu "\n  Choose a team, or search the commands of both:\n" \
            18 62 7 \
            "1" "Blue team" \
            "2" "Red team" \
            "3" "Search all the commands" \
            "4" "Quick reference" \
            "5" "Ports and protocols" \
            "6" "About" \
            "q" "Quit" \
            3>&1 1>&2 2>&3) || { clear; exit 0; }

        case "$choice" in
            1) source "$MOD_DIR/blue/menu.sh"; blue_menu ;;
            2) source "$MOD_DIR/red/menu.sh"; red_menu ;;
            3) global_search ;;
            4) source "$MOD_DIR/blue/quick_ref.sh"; quick_ref_menu ;;
            5) source "$MOD_DIR/red/ports.sh"; ports_menu ;;
            6) about_screen ;;
            q) clear; exit 0 ;;
        esac
    done
}

about_screen() {
    dialog \
        --backtitle "$(backtitle)" \
        --title " About " \
        --msgbox "\n\
Field Manual ${VERSION}, a command reference for blue and red teams.\n\
By Ali AlEnezi (Site@hotmail.com), MIT license.\n\
https://github.com/SiteQ8/field-manual\n\
\n\
The commands come from two books:\n\
Blue Team Field Manual (BTFM), by Alan White and Ben Clark\n\
Red Team Field Manual v2 (RTFM), by Ben Clark and Nick Downer\n\
\n\
It runs none of them. Use them only on systems you own or have\n\
written permission to test.\n\
\n\
Move with the arrow keys or a number, open with Enter, go back with Esc." \
        20 76
}

check_deps
main_menu
