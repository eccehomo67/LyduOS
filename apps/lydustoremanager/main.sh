#!/bin/bash

BASE=~/LyduOSbeta/apps

echo "🏪 Lydu Store Manager"

while true; do

    echo ""
    echo "1) Install app"
    echo "2) Remove app"
    echo "3) List installed apps"
    echo "4) Update app (via LyduGet)"
    echo "5) Exit"

    read opt

    # ================= INSTALL =================
    if [ "$opt" = "1" ]; then
        echo "Enter app name:"
        read app

        echo "Installing $app..."

        mkdir -p "$BASE/$app"

        echo "#!/bin/bash" > "$BASE/$app/main.sh"
        echo "echo Running $app" >> "$BASE/$app/main.sh"

        chmod +x "$BASE/$app/main.sh"

        echo "✔ Installed: $app"
    fi

    # ================= REMOVE =================
    if [ "$opt" = "2" ]; then
        echo "Enter app name:"
        read app

        rm -rf "$BASE/$app"

        echo "🗑 Removed: $app"
    fi

    # ================= LIST =================
    if [ "$opt" = "3" ]; then
        echo "📦 Installed apps:"
        ls "$BASE"
    fi

    # ================= UPDATE =================
    if [ "$opt" = "4" ]; then
        echo "Enter app name:"
        read app

        echo "Updating $app via LyduGet..."

        # simulación de update real
        bash ~/LyduOSbeta/apps/lyduget/main.sh
    fi

    # ================= EXIT =================
    if [ "$opt" = "5" ]; then
        echo "Closing Store Manager..."
        break
    fi

done
