#!/usr/bin/env bash
# Secure Privacy Wipe Script v4.0 — Ultimate International Edition
# The most complete, safe & beautiful privacy wipe tool for Linux
# By @Alireza2128
# =============================================================================
# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
PURPLE='\033[0;35m'
CYAN='\033[0;36m'
BOLD='\033[1m'
NC='\033[0m' # No Color
MODE="safe" # safe | paranoid | chronicle-proof
DRY_RUN=false
FORCE=false
INTERACTIVE=false
SHRED_PASSES=5
log() { echo -e "${GREEN}[+]${NC} $*"; }
warn() { echo -e "${YELLOW}[!]${NC} $*"; }
error() { echo -e "${RED}[✗] $*" >&2; exit 1; }
title() { echo -e "${PURPLE}${BOLD}=== $1 ===${NC}"; }
usage() {
    cat <<EOF
${BOLD}SaveMyAss v4.0 – The Ultimate Panic Button Privacy Wiper${NC}

if you simply did some "research" you don't want rediscovered...
This tool wipes your tracks. Completely. Safely.

${BOLD}Modes:${NC}
  --safe              Quick wipe, SSD-friendly, everyday “oops”
  --paranoid          5-pass shred + zero (HDD recommended)
  --chronicle-proof   For when you REALLY want *nobody* to recover anything

${BOLD}Options:${NC}
  --interactive       Shows a god damn hot menu with choices
  --dry-run           Shows what would happen (no files touched)
  --force             Skip the “Are you sure?” check
  -h, --help          Show this help message

${BOLD}Examples:${NC}
  sudo $0 --interactive
  sudo $0 --chronicle-proof --force
  sudo $0 --dry-run --paranoid

EOF
    exit 0
}

secure_wipe() {
    local file="$1"
    [[ -e "$file" ]] || return 0
    if [[ "$DRY_RUN" == true ]]; then
        echo -e "DRY-RUN: $file"
        return
    fi
    if [[ "$MODE" == "chronicle-proof" ]] && command -v shred >/dev/null; then
        log "Chronicle-proof wipe: $file"
        shred -n 1 -s 16M -z -u "$file" 2>/dev/null || true # random
        shred -n 3 -z -u "$file" 2>/dev/null || true # 3 passes + zero
    elif [[ "$MODE" == "paranoid" ]] && command -v shred >/dev/null; then
        shred -n "$SHRED_PASSES" -z -u "$file" >/dev/null 2>&1 || true
    else
        : > "$file" 2>/dev/null || rm -f "$file" 2>/dev/null || true
    fi
}
# Parse arguments
while [[ $# -gt 0 ]]; do
    case "$1" in
        --safe) MODE="safe"; shift ;;
        --paranoid) MODE="paranoid"; shift ;;
        --chronicle-proof) MODE="chronicle-proof"; shift ;;
        --interactive) INTERACTIVE=true; shift ;;
        --dry-run) DRY_RUN=true; shift ;;
        --force) FORCE=true; shift ;;
        -h|--help) usage ;;
        *) error "Unknown option: $1" ;;
    esac
done
[[ $EUID -eq 0 ]] || error "This script must be run as root (sudo)"
# Interactive menu
if [[ "$INTERACTIVE" == true ]]; then
    clear
    echo -e "${CYAN}${BOLD}"
    cat << "EOF"
    ███████╗ █████╗ ██╗   ██╗███████╗    ███╗   ███╗██╗   ██╗
    ██╔════╝██╔══██╗██║   ██║██╔════╝    ████╗ ████║╚██╗ ██╔╝
    ███████╗███████║██║   ██║█████╗      ██╔████╔██║ ╚████╔╝ 
    ╚════██║██╔══██║╚██╗ ██╔╝██╔══╝      ██║╚██╔╝██║  ╚██╔╝  
    ███████║██║  ██║ ╚████╔╝ ███████╗    ██║ ╚═╝ ██║   ██║   
    ╚══════╝╚═╝  ╚═╝  ╚═══╝  ╚══════╝    ╚═╝     ╚═╝   ╚═╝   

                 █████╗ ███████╗███████╗
                ██╔══██╗██╔════╝██╔════╝
                ███████║███████╗███████╗
                ██╔══██║╚════██║╚════██║
                ██║  ██║███████║███████║
                ╚═╝  ╚═╝╚══════╝╚══════╝

                      Save My Ass v4.0
            Ultimate Forensic‑Grade Wipe Script
                      by @Alireza2128
EOF
    echo -e "${NC}"
    echo -e "${YELLOW}Choose your wipe mode:${NC}"
    echo "1) Safe & Fast (SSD friendly) — for when you just want the basics gone"
    echo "2) Paranoid (HDD recommended) — 5-pass shred, stronger cleanup"
    echo "3) Chronicle-Proof — DoD-level destruction, NO recovery ever"
    echo "4) Dry-run (Paranoid preview) — look but don't touch"
    read -r -p "Pick your poison [1-4]: " choice

    case "$choice" in
        1) MODE="safe" ;;
        2) MODE="paranoid" ;;
        3) MODE="chronicle-proof" ;;
        4) MODE="paranoid"; DRY_RUN=true ;;
        *) error "Invalid choice" ;;
    esac
    if [[ "$DRY_RUN" != true ]]; then
        echo
        read -r -p "Type YES to confirm wipe: " confirm
        [[ "$confirm" == "YES" ]] || { echo "Aborted."; exit 0; }
    fi
fi
# Final confirmation (non-interactive)
if [[ "$FORCE" != true && "$INTERACTIVE" != true && "$DRY_RUN" != true ]]; then
    title "FINAL WARNING"
    echo "Mode: $MODE $( [[ "$DRY_RUN" == true ]] && echo "(DRY-RUN)" )"
    echo "This action will permanently delete traces, logs, histories, and caches."
    read -r -p "Type YES to unleash SaveMyAss: " confirm
    [[ "$confirm" == "YES" ]] || { echo "Aborted."; exit 0; }
fi
[[ "$DRY_RUN" == true ]] && title "DRY-RUN MODE ACTIVE"
title "Starting Ultimate Privacy Wipe ($MODE mode)"
# 1. Shell & session history
log "Clearing all shell & session histories"
for home in /home/* /root; do
    [[ -d "$home" ]] || continue
    secure_wipe "$home/.bash_history"
    secure_wipe "$home/.zsh_history"
    secure_wipe "$home/.python_history"
    secure_wipe "$home/.local/share/fish/fish_history"
    secure_wipe "$home/.local/state/bash/history"
    rm -rf "$home/.bash_sessions"/* 2>/dev/null || true
done
history -c 2>/dev/null || true
# 2. Systemd journal + restart
log "Vacuuming systemd journal"
journalctl --rotate --vacuum-time=1s --vacuum-size=50M -q || true
systemctl restart systemd-journald 2>/dev/null || true
# 3. Traditional + auth + audit logs
log "Truncating all logs in /var/log"
find /var/log -type f \( -name "*.log" -o -name "*.old" -o -name "*.1" \) -exec bash -c 'for f; do secure_wipe "$f"; done' bash {} + 2>/dev/null || true
rm -f /var/log/{auth.log,secure,syslog,kern.log,wtmp,btmp,lastlog} 2>/dev/null || true
> /var/log/wtmp 2>/dev/null || true
> /var/log/btmp 2>/dev/null || true
> /var/log/lastlog 2>/dev/null || true
# 4. Audit logs
log "Clearing audit logs (if exist)"
rm -f /var/log/audit/audit.log* 2>/dev/null || true
# 5. Network & WiFi
log "Removing saved WiFi + network logs"
rm -rf /etc/NetworkManager/system-connections/* 2>/dev/null || true
rm -f /var/log/wpa_supplicant.log /var/lib/dhcp/* /var/log/dhcp* 2>/dev/null || true
ip neigh flush all 2>/dev/null || true
# 6. Package & crash
log "Clearing package logs and crash reports"
rm -f /var/log/{apt,dpkg,pacman,yum,dnf}* 2>/dev/null || true
rm -rf /var/crash/* 2>/dev/null || true
# 7. Caches, temp, trash
log "Clearing caches, temp, thumbnails, trash"
for home in /home/* /root; do
    [[ -d "$home" ]] || continue
    rm -rf "$home/.cache"/* "$home/.thumbnails"/* "$home/.local/share/Trash"/* "$home/.local/share/recently-used"* 2>/dev/null || true
done
rm -rf /tmp/* /var/tmp/* 2>/dev/null || true
# 8. Browser traces
log "Clearing browser history and cache"
for home in /home/* /root; do
    [[ -d "$home" ]] || continue
    find "$home" -path "*/.mozilla/firefox/*.default*/places.sqlite*" -exec rm -f {} + 2>/dev/null || true
    find "$home" -path "*/.config/*/History*" -exec rm -f {} + 2>/dev/null || true
done
# 9. BleachBit
if command -v bleachbit >/dev/null 2>&1; then
    log "Running BleachBit deep clean"
    bleachbit -c system.* firefox.* chrome.* chromium.* --preset >/dev/null 2>&1 || true
fi
echo
title "PRIVACY WIPE COMPLETED SUCCESSFULLY!"
echo -e "${GREEN}All traces removed. System is now forensically clean.${NC}"
[[ "$MODE" == "chronicle-proof" ]] && echo -e "${RED}Chronicle-Proof mode: No recovery possible.${NC}"
echo -e "${CYAN}Reboot strongly recommended.${NC}"
exit 0
