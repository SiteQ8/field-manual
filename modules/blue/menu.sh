#!/usr/bin/env bash
# modules/blue/menu.sh

blue_menu() {
    while true; do
        local c
        c=$(dialog --clear --backtitle "$(backtitle)" \
            --title " Blue team " \
            --menu "\n  Choose one:\n" 22 64 9 \
            "1" "Preparation: key documents and the response plan" \
            "2" "Identify: scanning and enumeration" \
            "3" "Protect: firewalls and hardening" \
            "4" "Detect: network and log monitoring" \
            "5" "Respond: incident response" \
            "6" "Recover: system recovery" \
            "7" "Everyday commands: Windows and Linux" \
            "8" "Forensics: memory and disk analysis" \
            "9" "Windows event IDs" \
            3>&1 1>&2 2>&3) || return 0
        case "$c" in
            1) source "$MOD_DIR/blue/preparation.sh"; blue_preparation  ;;
            2) source "$MOD_DIR/blue/identify.sh";    blue_identify      ;;
            3) source "$MOD_DIR/blue/protect.sh";     blue_protect       ;;
            4) source "$MOD_DIR/blue/detect.sh";      blue_detect        ;;
            5) source "$MOD_DIR/blue/respond.sh";     blue_respond       ;;
            6) source "$MOD_DIR/blue/recover.sh";     blue_recover       ;;
            7) source "$MOD_DIR/blue/os_cheats.sh";   blue_os_cheats     ;;
            8) source "$MOD_DIR/blue/forensics.sh";   blue_forensics     ;;
            9) source "$MOD_DIR/blue/event_ids.sh";   blue_event_ids     ;;
        esac
    done
}
