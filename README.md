# Clear Prefix Plugin

A shell plugin that toggles `clear && ` prefix with a single keystroke (<kbd>Alt</kbd>+<kbd>E</kbd>).

## Features

- Toggle `clear && ` prefix with <kbd>Alt</kbd>+<kbd>E</kbd>
- Visual feedback when toggling
- Works with Zsh and Bash
- Easy installation and uninstallation

## Installation

### Automatic Installation

```bash
git clone https://github.com/your-username/clear-prefix-plugin.git
cd clear-prefix-plugin
chmod +x install.sh
./install.sh
```

### Manual Installation

1. Clone this repository:

```bash
git clone https://github.com/your-username/clear-prefix-plugin.git ~/.clear-prefix
```

1. Add to your shell config:

**For Zsh** (~/.zshrc):

```zsh
source ~/.clear-prefix/clear-prefix.plugin.zsh
```

**For Bash** (~/.bashrc):

```bash
source ~/.clear-prefix/clear-prefix.plugin.bash
```

## Usage

1. Type any command in your terminal
2. Press <kbd>Alt</kbd>+<kbd>E</kbd> to add `clear && ` prefix
3. Press <kbd>Alt</kbd>+<kbd>E</kbd> again to remove the prefix
4. Press Enter to execute

### Example

```bash
$ ls -la          # Type your command
# Press Alt+E
$ clear && ls -la # Prefix added, press Enter to clear screen and list files
```

## Why use this instead of <kbd>Ctrl</kbd>+<kbd>L</kbd>?

- <kbd>Ctrl</kbd>+<kbd>L</kbd> only clears the visible area in most terminals
- This plugin executes `clear && ` which truly clears terminal history in supported terminals
- Command output remains in history for later reference (unlike ` | less`)

## Compatibility Note

The effectiveness of clear command varies by terminal emulator:

✅ Fully supported in: Alacritty, xterm, and other terminals that clear scrollback history
⚠️ Partial support in: Some terminals may only clear the visible area

## Commands

- `clear-prefix-status` - Check if plugin is active
- `clear-prefix-uninstall` - Remove the plugin

## Configuration

Set `CLEAR_PREFIX_VERBOSE=0` to disable visual feedback:

```bash
export CLEAR_PREFIX_VERBOSE=0
```

## Uninstallation

Run:

```bash
clear-prefix-uninstall
```

Or manually remove the source line from your shell config.

## License

MIT
