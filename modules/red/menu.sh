#!/usr/bin/env bash
# modules/red/menu.sh

red_menu() {
    while true; do
        local c
        c=$(dialog --clear --backtitle "$(backtitle)" \
            --title " Red team " \
            --menu "\n  Choose one:\n" 24 65 11 \
            "1"  "OSINT: recon and intelligence" \
            "2"  "Windows: enumeration and exploitation" \
            "3"  "Linux: enumeration and exploitation" \
            "4"  "macOS" \
            "5"  "Ports: common ports and protocols" \
            "6"  "Exploitation: web, Metasploit, payloads" \
            "7"  "Post exploitation: lateral movement and loot" \
            "8"  "Credentials: Mimikatz, hashes, Kerberos" \
            "9"  "Tunneling: pivoting and proxies" \
            "10" "Scripting: PowerShell, Bash, Python" \
            "11" "Tips: tricks and reverse shells" \
            3>&1 1>&2 2>&3) || return 0
        case "$c" in
            1)  source "$MOD_DIR/red/osint.sh";    red_osint     ;;
            2)  source "$MOD_DIR/red/windows.sh";  red_windows   ;;
            3)  source "$MOD_DIR/red/linux.sh";    red_linux     ;;
            4)  source "$MOD_DIR/red/macos.sh";    red_macos     ;;
            5)  source "$MOD_DIR/red/ports.sh";    ports_menu    ;;
            6)  source "$MOD_DIR/red/exploit.sh";  red_exploit   ;;
            7)  source "$MOD_DIR/red/postex.sh";   red_postex    ;;
            8)  source "$MOD_DIR/red/creds.sh";    red_creds     ;;
            9)  source "$MOD_DIR/red/tunneling.sh"; red_tunneling ;;
            10) source "$MOD_DIR/red/scripting.sh"; red_scripting ;;
            11) source "$MOD_DIR/red/tips.sh";     red_tips      ;;
        esac
    done
}
