#!/usr/bin/env bash
# Run waybar and restart it if it crashes.
#
# waybar 0.15.0 can segfault in its mpris module after a monitor disconnects
# and comes back. Only crashes trigger a restart: a normal exit or a
# `pkill waybar` (used by cycle-theme.py) ends this script too.

quick_crashes=0
while true; do
    started=$SECONDS
    waybar
    status=$?

    case $status in
        134|135|136|139) ;;  # SIGABRT, SIGBUS, SIGFPE, SIGSEGV
        *) exit "$status" ;;
    esac

    # Give up if it keeps dying right after launch.
    if (( SECONDS - started < 10 )); then
        quick_crashes=$((quick_crashes + 1))
    else
        quick_crashes=0
    fi
    if (( quick_crashes >= 5 )); then
        echo "start-waybar: waybar keeps crashing at startup, giving up" >&2
        exit "$status"
    fi

    echo "start-waybar: waybar crashed (status $status), restarting" >&2
    sleep 1
done
