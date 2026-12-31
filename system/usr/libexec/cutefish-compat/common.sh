#!/usr/bin/env bash
# Shared helper library for MotiusOS 1.2.4 Universal App Compatibility Layer & Desktop Tools.

CF_DATA_DIR="${XDG_DATA_HOME:-$HOME/.local/share}/cutefish-compat"
CF_CACHE_DIR="${XDG_CACHE_HOME:-$HOME/.cache}/cutefish-compat"
CF_APP_DIR="${XDG_DATA_HOME:-$HOME/.local/share}/applications"
CF_LIBEXEC="/usr/libexec/cutefish-compat"

mkdir -p "$CF_DATA_DIR" "$CF_CACHE_DIR" "$CF_APP_DIR"

cf_decode_uri() {
    local target="$1"
    if [[ "$target" == file://* ]]; then
        python3 -c 'import sys, urllib.parse; print(urllib.parse.unquote(urllib.parse.urlparse(sys.argv[1]).path))' "$target" 2>/dev/null || printf '%s\n' "${target#file://}"
    else
        printf '%s\n' "$target"
    fi
}

cf_init_wayland_env() {
    local uid
    uid=$(id -u)
    export XDG_RUNTIME_DIR="${XDG_RUNTIME_DIR:-/run/user/${uid}}"
    export DBUS_SESSION_BUS_ADDRESS="${DBUS_SESSION_BUS_ADDRESS:-unix:path=${XDG_RUNTIME_DIR}/bus}"

    # Verify or auto-discover a live Wayland socket without blindly forcing GDK_BACKEND=wayland
    if [[ -z "${WAYLAND_DISPLAY:-}" || ! -S "${XDG_RUNTIME_DIR}/${WAYLAND_DISPLAY}" ]]; then
        local sock base found=""
        for sock in "${XDG_RUNTIME_DIR}"/cutefish-[0-9]* "${XDG_RUNTIME_DIR}"/wayland-[0-9]*; do
            [[ -S "$sock" ]] || continue
            base=$(basename "$sock")
            [[ "$base" == *.lock || "$base" == *-shell.control ]] && continue
            found="$base"
            break
        done
        if [[ -n "$found" ]]; then
            export WAYLAND_DISPLAY="$found"
        else
            unset WAYLAND_DISPLAY 2>/dev/null || true
        fi
    fi

    # Verify or auto-discover a live XWayland / X11 DISPLAY for Wine, X11 apps & GTK fallback
    local disp_ok=0
    if [[ -n "${DISPLAY:-}" && "${DISPLAY}" == :* ]]; then
        local dnum="${DISPLAY#:}"
        dnum="${dnum%%.*}"
        [[ -S "/tmp/.X11-unix/X${dnum}" ]] && disp_ok=1
    fi
    if [[ "$disp_ok" == "0" ]]; then
        local xs best="" any="" xnum xuid
        for xs in /tmp/.X11-unix/X[0-9]*; do
            [[ -S "$xs" ]] || continue
            xnum="${xs##*/X}"
            xuid=$(stat -c '%u' "$xs" 2>/dev/null || echo -1)
            if [[ "$xuid" == "$uid" && -z "$best" ]]; then
                best=":${xnum}"
            fi
            [[ -z "$any" ]] && any=":${xnum}"
        done
        if [[ -n "$best" ]]; then
            export DISPLAY="$best"
        elif [[ -n "$any" ]]; then
            export DISPLAY="$any"
        fi
    fi
}

cf_notify() {
    local title="$1"
    local body="$2"
    if command -v notify-send >/dev/null 2>&1 && [[ -n "${DISPLAY:-}${WAYLAND_DISPLAY:-}" ]]; then
        notify-send --app-name="MotiusOS" -- "$title" "$body" || true
    else
        printf '[MotiusOS] %s: %s\n' "$title" "$body"
    fi
}

cf_run_in_terminal() {
    local title="$1"
    shift
    if [[ -t 0 && -t 1 ]]; then
        "$@"
        return $?
    fi

    local q_title cmd_str done_file q_done start_file q_start tmp_base
    if [[ -n "${XDG_RUNTIME_DIR:-}" && -d "${XDG_RUNTIME_DIR}" && -w "${XDG_RUNTIME_DIR}" ]]; then
        tmp_base="${XDG_RUNTIME_DIR}"
    else
        tmp_base="${CF_CACHE_DIR}"
        mkdir -p "$tmp_base" 2>/dev/null || tmp_base="/tmp"
    fi
    done_file=$(mktemp "${tmp_base}/motius-term-done.XXXXXX")
    start_file="${done_file}.started"
    rm -f "$done_file" "$start_file"

    printf -v q_title '%q' "$title"
    printf -v cmd_str '%q ' "$@"
    printf -v q_done '%q' "$done_file"
    printf -v q_start '%q' "$start_file"

    # Sentinel file guarantees cf_run_in_terminal ALWAYS waits until the command inside the
    # terminal actually finishes — even when cutefish-terminal hands off to an existing instance!
    local runner="touch ${q_start}; trap 'echo \${status:-1} > ${q_done}' EXIT; printf '=== %s ===\\n\\n' ${q_title}; set +e; ${cmd_str}; status=\$?; echo ''; if [ \$status -ne 0 ]; then echo \"Exited with error code \$status\"; fi; echo \$status > ${q_done}; read -rp 'Press Enter to close...' _; exit \$status"

    local term_bin=""
    if command -v cutefish-terminal >/dev/null 2>&1 && [[ -n "${DISPLAY:-}${WAYLAND_DISPLAY:-}" ]]; then
        term_bin="cutefish-terminal"
    elif command -v x-terminal-emulator >/dev/null 2>&1 && [[ -n "${DISPLAY:-}${WAYLAND_DISPLAY:-}" ]]; then
        term_bin="x-terminal-emulator"
    fi

    if [[ -n "$term_bin" ]]; then
        "$term_bin" -e bash -c "$runner" &
        local tpid=$!
        # Wait up to 8s for the terminal shell to signal start; if it does, wait until done_file appears
        local waited=0
        while [[ ! -f "$start_file" && ! -f "$done_file" ]]; do
            if ! kill -0 "$tpid" 2>/dev/null && (( waited >= 15 )); then
                break
            fi
            sleep 0.2
            waited=$((waited + 1))
            (( waited < 40 )) || break
        done
        if [[ -f "$start_file" || -f "$done_file" ]]; then
            while [[ ! -f "$done_file" ]]; do
                sleep 0.25
            done
            local rc
            rc=$(tr -dc '0-9' < "$done_file" 2>/dev/null || echo 0)
            rm -f "$done_file" "$start_file"
            return "${rc:-0}"
        fi
        # Terminal failed to launch at all — fall back directly
        wait "$tpid" 2>/dev/null || true
        rm -f "$done_file" "$start_file"
        "$@"
        return $?
    else
        rm -f "$done_file" "$start_file"
        "$@"
        return $?
    fi
}

cf_touch_activity() {
    local layer="$1"
    date +%s > "$CF_CACHE_DIR/last_active_${layer}"
}

cf_rss_kb_for_pattern() {
    local pattern="$1"
    local total=0
    local page_kb pid rss
    page_kb=$(( $(getconf PAGESIZE 2>/dev/null || echo 4096) / 1024 ))
    [[ "$page_kb" -gt 0 ]] || page_kb=4
    while read -r pid; do
        [[ -r "/proc/$pid/statm" ]] || continue
        rss=$(awk '{print $2}' "/proc/$pid/statm" 2>/dev/null || echo 0)
        [[ "$rss" =~ ^[0-9]+$ ]] || rss=0
        total=$((total + rss * page_kb))
    done < <(pgrep -u "$UID" -f "$pattern" 2>/dev/null || true)
    echo "$total"
}
