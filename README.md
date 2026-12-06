# Nova OS

> **Experimental project:** Nova OS is a community/vibecoded desktop shell built by Gemini and Claude. It is not an official operating system or Microsoft project.

Nova OS is a full-screen Windows 10/11 desktop shell based on `main.py`. It provides a Big Picture-style interface while retaining access to native Windows windows and applications.

## Features

- **Integrated desktop shell** — full-screen interface with an app library, themes, weather, clock, and system telemetry
- **NovaDesktop** — isolated desktop folder at `~/novashell~desktop`, with Windows Desktop fallback
- **Custom taskbar** — running-window controls, window thumbnails, app search, favorites, and recent apps
- **Alt+Tab replacement** — centered window switcher with thumbnail previews
- **File explorer** — browse disks and folders, search the PC, create folders, pin items to NovaDesktop, and move files to the Recycle Bin
- **Nova Konsole** — built-in command terminal
- **Quick Notes** — persistent notes stored in `~/.novashell_notes.txt`
- **Gemini assistant** — optional API-assisted commands and OS actions
- **Command palette** — open with `Ctrl+P`, with calculator, URL, command, theme, and system actions
- **Hardware controls** — volume, brightness, Wi-Fi status, media keys, and CPU/RAM monitoring
- **Gamepad support** — navigation, confirmation, mouse mode, screenshots, and rumble support
- **Customization** — multiple themes, custom accent and wallpaper settings, mouse speed, clock format, and taskbar behavior
- **Updates** — automatic update checks, downloading/installation, backups, and restore support

## Requirements

- Windows 10 or Windows 11
- Python 3.13 or newer recommended; Python JIT is enabled by `main.py`
- [PyQt6](https://www.riverbankcomputing.com/software/pyqt/)

Install the main dependency:

```powershell
python -m pip install PyQt6
```

The shell can run with only PyQt6. Additional features are enabled when these optional packages are available:

```powershell
python -m pip install pygame psutil pycaw comtypes screen_brightness_control numba
```

## Run

From the repository directory:

```powershell
python main.py
```

The application starts fullscreen and shows the first-run setup wizard when no configuration file exists.

## Keyboard and gamepad shortcuts

| Shortcut | Action |
| --- | --- |
| `Win` | Open the Nova OS shell |
| `Alt+Tab` / `Ctrl+Tab` | Open the window switcher |
| `Shift+Alt+Tab` / `Ctrl+Shift+Tab` | Move to the previous window |
| `Ctrl+P` | Open the command palette |
| `Ctrl+K` or `Ctrl+F` | Focus app search |
| `F12` | Take a screenshot |
| `F1` | Show keyboard shortcuts |
| `Win+I` | Open Windows Settings |
| `Win+E` | Open NovaDesktop |

The command palette also accepts:

- `= 12*8` for calculations
- `> command` to run a command in Nova Konsole
- `http://` or `https://` URLs to open in the browser

## Configuration

Nova OS stores its local configuration and data in the current Windows user's home directory:

- Configuration: `~/.novashell_config.json`
- Notes: `~/.novashell_notes.txt`
- NovaDesktop: `~/novashell~desktop`
- Update backups: `~/.novashell_backups`

Open **Customization** from the shell or setup wizard to change the theme, wallpaper, weather city, taskbar visibility, desktop mode, JIT setting, mouse speed, and gamepad rumble.

Gemini features require a Gemini API key, entered in the Gemini assistant panel.
