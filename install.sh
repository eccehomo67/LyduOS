#!/bin/bash

echo "=============================="
echo "   LyduOS 1.0 Installer"
echo "=============================="
echo ""

REPO="https://github.com/eccehomo67/LyduOS.git"
INSTALL_DIR="$HOME/LyduOS"

# ================= DESCARGA =================
echo "Cloning LyduOS..."
git clone "$REPO" "$INSTALL_DIR" 2>/dev/null

if [ $? -ne 0 ]; then
    echo "⚠️ Repo already exists, updating..."
    cd "$INSTALL_DIR" || exit
    git pull
else
    cd "$INSTALL_DIR" || exit
fi

# ================= PERMISOS =================
echo ""
echo "Setting permissions..."

chmod +x apps/*/main.sh 2>/dev/null
chmod +x system/*.sh 2>/dev/null

# ================= COMPILACIÓN =================
echo ""
echo "Compiling LyduOS..."

g++ LyduOS.cpp -o lyduos

if [ $? -ne 0 ]; then
    echo "❌ Compilation failed. Install g++ first."
    exit 1
fi

# ================= FINAL =================
echo ""
echo "=============================="
echo "LyduOS installed successfully!"
echo "=============================="
echo ""
echo "Run it with:"
echo ""
echo "cd ~/LyduOS"
echo "./lyduos"
echo ""
