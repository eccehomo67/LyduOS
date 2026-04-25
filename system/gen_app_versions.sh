#!/bin/bash

BASE=~/LyduOSbeta/apps

echo "Generating version.cfg for all apps..."

for app in "$BASE"/*; do

    if [ -d "$app" ]; then

        APP_DIR=$(basename "$app")
        CFG="$app/version.cfg"

        # si ya existe, no lo sobrescribe
        if [ -f "$CFG" ]; then
            echo "✔ Skipping $APP_DIR (already has version.cfg)"
            continue
        fi

        # nombre bonito (primera letra mayúscula)
        APP_NAME=$(echo "$APP_DIR" | sed 's/.*/\u&/')

        cat <<EOF > "$CFG"
APP_NAME=$APP_NAME
APP_VERSION=1.0
APP_BUILD=32
APP_AUTHOR=Dev
EOF

        echo "✔ Created version.cfg for $APP_DIR"

    fi

done

echo "Done."
