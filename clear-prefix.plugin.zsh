#!/usr/bin/env zsh

# Clear Prefix Plugin for Zsh
# Description: Toggle "clear && " prefix with Alt+E

function toggle-clear-prefix {
    if [[ $BUFFER == "clear && "* ]]; then
        BUFFER="${BUFFER#clear && }"
        [[ -n "$CLEAR_PREFIX_VERBOSE" ]] && zle -M "✓ Removed 'clear &&' prefix"
    else
        BUFFER="clear && $BUFFER"
        [[ -n "$CLEAR_PREFIX_VERBOSE" ]] && zle -M "✓ Added 'clear &&' prefix"
    fi
    CURSOR=$#BUFFER
}

zle -N toggle-clear-prefix
bindkey '^[e' toggle-clear-prefix

function clear-prefix-uninstall {
    bindkey -r '^[e'
    unset -f toggle-clear-prefix
    unset -f clear-prefix-uninstall
    [[ -n "$CLEAR_PREFIX_VERBOSE" ]] && echo "Clear Prefix plugin uninstalled"
}

function clear-prefix-status {
    local keys=$(bindkey | grep '^"\\e e"')
    if [[ -n "$keys" ]]; then
        echo "✓ Clear Prefix plugin is active (Alt+E)"
    else
        echo "✗ Clear Prefix plugin is not active"
    fi
}

: ${CLEAR_PREFIX_VERBOSE:=1}

[[ -n "$CLEAR_PREFIX_VERBOSE" ]] && echo "✓ Clear Prefix plugin loaded (Alt+E to toggle)"