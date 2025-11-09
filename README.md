# Capstone Project (Bash)

A simple, fast-to-build capstone project that automates common Linux system maintenance tasks:
- Automated backups
- System update & cleanup
- Log monitoring with alerts
- Interactive menu

## Features
- Works on most Debian/Ubuntu systems (with smart package manager detection for others).
- Configurable paths via `.env`.
- Safe operations with clear logs.
- Each script can run standalone or via the unified `menu.sh`.

## Project Structure
```
system-maintenance-suite/
├── README.md
├── .env
├── .gitignore
├── menu.sh
├── backup.sh
├── update_cleanup.sh
└── log_monitor.sh
```

## Quick Start

> **Prereqs:** Bash 4+, standard GNU utils. For updates, `apt` is used by default. The script will try to detect `dnf`/`yum`/`pacman` if `apt` is unavailable.

1) **Make scripts executable**
```bash
chmod +x menu.sh backup.sh update_cleanup.sh log_monitor.sh
```

2) **Edit `.env`** if you need custom paths:
```bash
# Paths used by backup.sh
BACKUP_SOURCE="$HOME/Documents"
BACKUP_DEST="$HOME/backup"

# Log file to monitor
LOG_FILE="/var/log/syslog"   # try /var/log/auth.log on some distros
```

3) **Run the menu**
```bash
./menu.sh
```

4) **Run scripts directly (optional)**
```bash
./backup.sh                 # Runs a timestamped backup
./update_cleanup.sh         # Updates packages and cleans unused cruft
./log_monitor.sh error      # Alerts on the word "error" (default)
```

## Demo Scenarios (for your presentation)
- **Backup demo:** Create a test folder `~/Documents/demo` with some files, then run `./backup.sh` and show the timestamped folder in `~/backup`.
- **Update demo:** Run `./update_cleanup.sh` (no output? show dry-run option by pressing `n` when asked for confirmation).
- **Log monitoring demo:** In a second terminal, append a matching word to the log: `logger "error: just a demo"`. Show alert appears in the monitor terminal.

## Safety Notes
- Backup uses `rsync` if available; otherwise falls back to `cp -a`.
- Update script asks for confirmation before running privileged operations.
- Log monitor only reads logs; it does not require sudo (unless your log file is root-owned).

## GitHub Instructions (push this project)
```bash
git init
git add .
git commit -m "Initial commit: System Maintenance Suite"
# replace with your repo URL
git remote add origin https://github.com/<your-user>/<your-repo>.git
git branch -M main
git push -u origin main
```

## License
MIT — free to use and modify.
