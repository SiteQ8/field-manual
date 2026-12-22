#!/usr/bin/env bash
# install.sh: copies Field Manual to ~/.local and makes the command field-manual
# Author: Ali AlEnezi <Site@hotmail.com>
# GitHub: https://github.com/SiteQ8/field-manual

set -euo pipefail

INSTALL_DIR="${HOME}/.local/share/field-manual"
BIN_DIR="${HOME}/.local/bin"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

RED='\033[0;31m'; GRN='\033[0;32m'; YLW='\033[1;33m'
CYN='\033[0;36m'; NC='\033[0m'

check_deps() {
    local missing=()

    command -v bash   &>/dev/null || missing+=("bash")
    command -v dialog &>/dev/null || missing+=("dialog")

    if [[ ${#missing[@]} -gt 0 ]]; then
        echo -e "${YLW}Missing: ${missing[*]}. Installing with the package manager of the system.${NC}"
        install_deps "${missing[@]}"
    fi
}

install_deps() {
    local pkgs=("$@")
    if   command -v apt-get &>/dev/null; then sudo apt-get install -y "${pkgs[@]}"
    elif command -v dnf     &>/dev/null; then sudo dnf install -y "${pkgs[@]}"
    elif command -v yum     &>/dev/null; then sudo yum install -y "${pkgs[@]}"
    elif command -v pacman  &>/dev/null; then sudo pacman -S --noconfirm "${pkgs[@]}"
    elif command -v brew    &>/dev/null; then brew install "${pkgs[@]}"
    else
        echo -e "${RED}No package manager was found. Install this first: ${pkgs[*]}${NC}"
        exit 1
    fi
}

do_install() {
    echo "Copying to ${INSTALL_DIR}"

    mkdir -p "${INSTALL_DIR}" "${BIN_DIR}"

    # Copy all files
    cp -R "${SCRIPT_DIR}/." "${INSTALL_DIR}/"

    # Make scripts executable
    find "${INSTALL_DIR}" -name "*.sh" -exec chmod +x {} \;
    chmod +x "${INSTALL_DIR}/field-manual.sh"

    # Create wrapper in ~/.local/bin
    cat > "${BIN_DIR}/field-manual" << EOF
#!/usr/bin/env bash
exec "${INSTALL_DIR}/field-manual.sh" "\$@"
EOF
    chmod +x "${BIN_DIR}/field-manual"
}

check_path() {
    case ":${PATH}:" in
        *":${BIN_DIR}:"*) ;;
        *)  echo -e "${YLW}${BIN_DIR} is not in your PATH. Add this line to ~/.bashrc or ~/.zshrc:${NC}"
            echo -e "${CYN}    export PATH=\"\${PATH}:${BIN_DIR}\"${NC}" ;;
    esac
}

uninstall() {
    rm -rf "${INSTALL_DIR}"
    rm -f "${BIN_DIR}/field-manual"
    echo -e "${GRN}Field Manual is removed.${NC}"
    exit 0
}

case "${1:-install}" in
    uninstall|remove|-u) uninstall ;;
    install|-i|*)
        check_deps
        do_install
        echo -e "${GRN}Installed. Open it with: ${CYN}field-manual${NC}"
        check_path
        ;;
esac
