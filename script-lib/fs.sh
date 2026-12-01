#!/usr/bin/env bash

run_cmd() {
    if [ "${DRY_RUN:-0}" -eq 1 ]; then
        log_dry "$@"
    else
        "$@"
    fi
}

sync_dir() {
    local src_name="$1"
    local dst_dir="$2"
    local src_dir="$REPO_ROOT/$src_name"

    if [ ! -d "$src_dir" ]; then
        log_warn "Skipping dir $src_name (missing $src_dir)"
        return 0
    fi

    run_cmd mkdir -p "$dst_dir"

    if [ -d "$dst_dir" ] && [ -n "$(ls -A "$dst_dir" 2>/dev/null)" ]; then
        run_cmd mkdir -p "$BACKUP_DIR/$src_name"
        run_cmd cp -a "$dst_dir/." "$BACKUP_DIR/$src_name/"
    fi

    run_cmd cp -a "$src_dir/." "$dst_dir/"
    log_ok "Synced dir: $src_name -> $dst_dir"
}

sync_file() {
    local src_rel="$1"
    local dst_file="$2"
    local src_file="$REPO_ROOT/$src_rel"

    if [ ! -f "$src_file" ]; then
        log_warn "Skipping file $src_rel (missing $src_file)"
        return 0
    fi

    run_cmd mkdir -p "$(dirname "$dst_file")"

    if [ -e "$dst_file" ] || [ -L "$dst_file" ]; then
        run_cmd mkdir -p "$BACKUP_DIR/$(dirname "$src_rel")"
        run_cmd cp -a "$dst_file" "$BACKUP_DIR/$src_rel"
    fi

    run_cmd cp -a "$src_file" "$dst_file"
    log_ok "Synced file: $src_rel -> $dst_file"
}
