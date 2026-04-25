#!/bin/bash

BASE=~/LyduOSbeta/apps

echo "🏪 LyduStore v2"

while true; do

    echo ""
    echo "Categories:"
    echo "1) 🎮 Games"
    echo "2) 📄 Office"
    echo "3) 🌿 Relax / Reading"
    echo "4) 🐚 Bash Exclusive"
    echo "5) Exit"

    read opt

    # ================= GAMES =================
    if [ "$opt" = "1" ]; then
        echo "🎮 Games:"
        echo "- lyducalc (simple game mode optional)"
        echo "- future: arcade apps"
        echo ""
        echo "Type app to install:"
        read app
        bash "$BASE/lydushell/main.sh" <<< "run $app"
    fi

    # ================= OFFICE =================
    if [ "$opt" = "2" ]; then
        echo "📄 Office Apps:"
        echo "- lyduoffice"
        echo "- lyducalc"
        echo ""
        echo "Install app:"
        read app
        bash "$BASE/lydushell/main.sh" <<< "run $app"
    fi

    # ================= RELAX =================
    if [ "$opt" = "3" ]; then
        echo "🌿 Relax Apps:"
        echo "- lydumusic"
        echo "- lydunavigator (reading mode)"
        echo ""
        echo "Install app:"
        read app
        bash "$BASE/lydushell/main.sh" <<< "run $app"
    fi

    # ================= BASH EXCLUSIVE =================
    if [ "$opt" = "4" ]; then
        echo "🐚 Bash Exclusive Tools:"
        echo "- bashshell"
        echo "- lydumanager"
        echo ""
        echo "Install app:"
        read app
        bash "$BASE/lydushell/main.sh" <<< "run $app"
    fi

    # ================= EXIT =================
    if [ "$opt" = "5" ]; then
        echo "Closing LyduStore..."
        break
    fi

done
