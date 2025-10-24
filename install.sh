#!/usr/bin/env bash

set -e

PLUGIN_NAME="clear-prefix"
PLUGIN_DIR="${HOME}/.${PLUGIN_NAME}"

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${GREEN}Installing Clear Prefix Plugin...${NC}"

mkdir -p "$PLUGIN_DIR"

cp clear-prefix.plugin.zsh "$PLUGIN_DIR/"
cp clear-prefix.plugin.bash "$PLUGIN_DIR/"
cp README.md "$PLUGIN_DIR/"

echo -e "${GREEN}✓ Plugin files copied to ${PLUGIN_DIR}${NC}"

detect_shell_config() {
    local shell_name=$(basename "$SHELL")
    local config_file=""

    case "$shell_name" in
        "zsh")
            config_file="${HOME}/.zshrc"
            ;;
        "bash")
            config_file="${HOME}/.bashrc"
            ;;
        *)
            echo -e "${YELLOW}⚠ Could not detect shell type. Please manually add the plugin.${NC}"
            return 1
            ;;
    esac

    echo "$config_file"
}

CONFIG_FILE=$(detect_shell_config)

if [[ -n "$CONFIG_FILE" && -f "$CONFIG_FILE" ]]; then
    if grep -q "clear-prefix" "$CONFIG_FILE"; then
        echo -e "${YELLOW}⚠ Plugin already installed in ${CONFIG_FILE}${NC}"
    else
        cat >> "$CONFIG_FILE" << EOF


# Clear Prefix Plugin - Toggle "clear && " with Alt+E
[[ -f "\${HOME}/.clear-prefix/clear-prefix.plugin.$(basename "$SHELL")" ]] && \\
    source "\${HOME}/.clear-prefix/clear-prefix.plugin.$(basename "$SHELL")"
EOF
        echo -e "${GREEN}✓ Plugin added to ${CONFIG_FILE}${NC}"
    fi
fi

echo -e "\n${GREEN}🎉 Installation complete!${NC}"
echo -e "${YELLOW}Please restart your terminal or run:${NC}"
echo -e "  source ${CONFIG_FILE}\n"
echo -e "${YELLOW}Usage:${NC}"
echo -e "  Press ${GREEN}Alt+E${NC} to toggle 'clear && ' prefix"
echo -e "  Run ${GREEN}clear-prefix-status${NC} to check plugin status"
echo -e "  Run ${GREEN}clear-prefix-uninstall${NC} to remove plugin"
