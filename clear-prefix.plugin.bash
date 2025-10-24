#!/usr/bin/env bash

# Clear Prefix Plugin for Bash
# Description: Toggle "clear && " prefix with Alt+E

_clear_prefix_toggle() {
    if [[ "$READLINE_LINE" == "clear && "* ]]; then
        READLINE_LINE="${READLINE_LINE#clear && }"
        [[ -n "$CLEAR_PREFIX_VERBOSE" ]] && echo "✓ Removed 'clear &&' prefix"
    else
        READLINE_LINE="clear && $READLINE_LINE"
        [[ -n "$CLEAR_PREFIX_VERBOSE" ]] && echo "✓ Added 'clear &&' prefix"
    fi
    READLINE_POINT=${#READLINE_LINE}
}

bind -x '"\ee":"_clear_prefix_toggle"'

clear_prefix_uninstall() {
    bind -r "\ee"
    unset -f _clear_prefix_toggle
    unset -f clear_prefix_uninstall
    [[ -n "$CLEAR_PREFIX_VERBOSE" ]] && echo "Clear Prefix plugin uninstalled"
}

clear_prefix_status() {
    local binding=$(bind -p | grep -E '^"\\e e"')
    if [[ -n "$binding" ]]; then
        echo "✓ Clear Prefix plugin is active (Alt+E)"
    else
        echo "✗ Clear Prefix plugin is not active"
    fi
}

: ${CLEAR_PREFIX_VERBOSE:=1}

[[ -n "$CLEAR_PREFIX_VERBOSE" ]] && echo "✓ Clear Prefix plugin loaded (Alt+E to toggle)"