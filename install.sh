#!/bin/sh
set -eu

export PATH="$HOME/.blood/bin:$PATH"
SCRIPT_DIR="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
BIN_DIR="$HOME/.blood/bin"
ZSHRC="$HOME/.zshrc"

BOLD='\033[1m'
GREEN='\033[32m'
CYAN='\033[36m'
YELLOW='\033[33m'
DIM='\033[2m'
RESET='\033[0m'

printf "${BOLD}${CYAN}== mac-heat installer ==${RESET}\n"

if ! command -v blood >/dev/null 2>&1; then
    printf "${YELLOW}Blood not found. Installing Blood...${RESET}\n"
    curl -fsSL https://blood-lang.org/install.sh | sh
    export PATH="$HOME/.blood/bin:$PATH"
fi

BLOOD_VER="$(blood --version 2>/dev/null || true)"
if [ -z "$BLOOD_VER" ]; then
    printf "Error: Blood installation failed or not in PATH.\n" >&2
    exit 1
fi
printf "  ${GREEN}✓${RESET} Toolchain : %s\n" "$BLOOD_VER"

cd "$SCRIPT_DIR"
START_TS="$(date +%s)"
blood build -o mac-heat >/dev/null
END_TS="$(date +%s)"
BUILD_SECS=$((END_TS - START_TS))

mkdir -p "$BIN_DIR"
cp mac-heat "$BIN_DIR/mac-heat"
chmod +x "$BIN_DIR/mac-heat"
printf "  ${GREEN}✓${RESET} Built     : mac-heat (%ss)\n" "$BUILD_SECS"
printf "  ${GREEN}✓${RESET} Installed : %s/mac-heat\n" "$BIN_DIR"

LINE='export PATH="$HOME/.blood/bin:$PATH"'
if [ ! -f "$ZSHRC" ] || ! grep -Fq "$LINE" "$ZSHRC"; then
    printf '\n%s\n' "$LINE" >> "$ZSHRC"
    printf "  ${YELLOW}!${RESET} PATH      : Added %s to %s (run 'source ~/.zshrc')\n" "$BIN_DIR" "$ZSHRC"
else
    printf "  ${GREEN}✓${RESET} PATH      : %s already configured\n" "$BIN_DIR"
fi

printf "\n${BOLD}Usage:${RESET}\n"
printf "  ${CYAN}mac-heat${RESET}                         ${DIM}# 2s live thermal & CPU anomaly scan${RESET}\n"
printf "  ${CYAN}mac-heat --interval 5 --top 10${RESET}   ${DIM}# 5s window, top 10 groups${RESET}\n"
printf "  ${CYAN}mac-heat --json${RESET}                  ${DIM}# machine-readable JSON output${RESET}\n"
printf "  ${CYAN}mac-heat --from-file <snap>${RESET}      ${DIM}# replay saved snapshot offline${RESET}\n"
