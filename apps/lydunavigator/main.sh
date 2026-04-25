#!/bin/bash

HISTORY_FILE=~/LyduOSbeta/system/nav_history.txt
mkdir -p ~/LyduOSbeta/system

echo "🌐 LyduNavigator"

while true; do

    echo ""
    echo "Options:"
    echo "1) Open URL"
    echo "2) Search web"
    echo "3) History"
    echo "4) Exit"

    read opt

    # ================= OPEN URL =================
    if [ "$opt" = "1" ]; then
        echo "Enter URL:"
        read url

        echo "$url" >> "$HISTORY_FILE"

        echo "Fetching page..."
        curl -L "$url" | sed 's/<[^>]*>//g' | head -n 40
    fi

    # ================= SEARCH =================
    if [ "$opt" = "2" ]; then
        echo "Search query:"
        read q

        url="https://duckduckgo.com/html/?q=$q"

        echo "$url" >> "$HISTORY_FILE"

        echo "Results:"
        curl -L "$url" | sed 's/<[^>]*>//g' | grep -E "http|www|search" | head -n 20
    fi

    # ================= HISTORY =================
    if [ "$opt" = "3" ]; then
        echo "📜 History:"
        cat "$HISTORY_FILE"
    fi

    # ================= EXIT =================
    if [ "$opt" = "4" ]; then
        echo "Closing LyduNavigator..."
        break
    fi

done
