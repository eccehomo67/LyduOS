#!/bin/bash

echo "💻 LyduShell CMD Interface"
echo "Type 'help' for commands"

while true; do
    echo ""
    echo -n "LyduShell> "
    read cmd

    # ================= HELP =================
    if [ "$cmd" = "help" ]; then
        echo "Commands:"
        echo "apps          - list apps"
        echo "run <app>     - run app"
        echo "switch-bash   - enter Termux Bash"
        echo "shutdown      - exit system"
        echo "calc          - open calculator"
        echo "music         - open music player"
    fi

    # ================= APPS =================
    if [ "$cmd" = "apps" ]; then
        ls ~/LyduOSbeta/apps
    fi

    # ================= SWITCH TO BASH =================
    if [ "$cmd" = "switch-bash" ]; then
        echo "Switching to Termux Bash..."
        bash
    fi

    # ================= SHUTDOWN =================
    if [ "$cmd" = "shutdown" ]; then
        echo "Shutting down LyduOS..."
        exit 0
    fi

    # ================= RUN APP =================
    if [[ "$cmd" == run* ]]; then
        app=${cmd#run }
        bash ~/LyduOSbeta/apps/$app/main.sh
    fi

    # ================= DIRECT APPS =================
    if [ "$cmd" = "calc" ]; then
        bash ~/LyduOSbeta/apps/lyducalc/main.sh
    fi

    if [ "$cmd" = "music" ]; then
        bash ~/LyduOSbeta/apps/lydumusic/main.sh
    fi

done
