#!/usr/bin/env bash

log_info() {
    printf '%s[INFO]%s %s\n' "$C_BLUE" "$C_RESET" "$1"
}

log_ok() {
    printf '%s[OK]%s   %s\n' "$C_GREEN" "$C_RESET" "$1"
}

log_warn() {
    printf '%s[WARN]%s %s\n' "$C_YELLOW" "$C_RESET" "$1"
}

log_err() {
    printf '%s[ERR]  %s%s\n' "$C_RED" "$1" "$C_RESET" >&2
}

log_dry() {
    printf '%s[DRY]%s ' "$C_CYAN" "$C_RESET"
    printf ' %q' "$@"
    printf '\n'
}
