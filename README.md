# SaveMyAss v4.0 — Ultimate Privacy Wiper for Linux

**Author:** @Alireza2128  
**Version:** 4.0  
**License:** MIT

---

## Introduction

`SaveMyAss` is a forensic-grade, terminal-based privacy wipe tool for Linux.  
It is designed to **completely remove traces** of user activity, caches, logs, browser history, session data, and more — safely and effectively.

Whether you want a quick cleanup or a multi-pass, unrecoverable destruction, SaveMyAss has a mode for every need.

> ⚠️ **Warning:** This tool can permanently delete data. Use responsibly.

---

## Features

- Clean shell histories: Bash, Zsh, Fish, Python, etc.
- Clear system logs and audit logs
- Remove browser history & caches (Firefox, Chrome, Chromium)
- Truncate package manager logs & crash reports
- Flush network logs & WiFi configurations
- Safe wipe modes: `safe`, `paranoid`, `chronicle-proof`
- Dry-run mode to preview actions
- Interactive menu with ASCII banner
- Compatible with SSDs & HDDs
- Optional deep-clean with BleachBit integration

---

## Modes

| Mode                 | Description                                           |
|---------------------|-------------------------------------------------------|
| `safe`              | Quick wipe, SSD-friendly, everyday cleanup          |
| `paranoid`          | 5-pass shred + zero, recommended for HDD            |
| `chronicle-proof`   | For maximum destruction — no recovery possible      |

---

## Installation

1. Clone the repository:

```bash
git clone https://github.com/YOUR_USERNAME/savemyass.git
cd savemyass
```
گگگ
Make the script executable:
```bash
chmod +x SaveMyAss.sh
```


## Usage

Basic usage:
```bash
sudo ./SaveMyAss.sh --safe
sudo ./SaveMyAss.sh --paranoid
sudo ./SaveMyAss.sh --chronicle-proof
```

Interactive mode:
```bash
sudo ./SaveMyAss.sh --interactive
```

Dry-run mode:
```bash
sudo ./SaveMyAss.sh --paranoid --dry-run
```

Force mode (skip confirmation prompts):
```bash
sudo ./SaveMyAss.sh --chronicle-proof --force
```

## Security & Responsibility

- This tool is extremely powerful and can delete all data permanently.

- Only run as root (or with sudo).

- Review the --dry-run mode before full execution.

- Use chronicle-proof mode with extreme caution.


## Contributing

Contributions are welcome!

Bug reports, pull requests, and feature requests are appreciated.

Please fork the repository and submit PRs.


## License

This project is licensed under the MIT License!
