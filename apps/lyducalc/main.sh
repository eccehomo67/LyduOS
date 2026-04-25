#!/bin/bash

echo "🧮 LyduCalc Stable"

while true; do
    echo ""
    echo -n "Enter expression (or exit): "
    read expr

    if [ "$expr" = "exit" ]; then
        echo "Closing LyduCalc..."
        break
    fi

    # eliminar espacios (evita errores raros)
    clean=$(echo "$expr" | tr -d ' ')

    # validar con bc de forma segura
    result=$(echo "$clean" | bc -l 2>/dev/null)

    if [ $? -eq 0 ] && [ -n "$result" ]; then
        echo "Result: $result"
    else
        echo "Invalid expression"
    fi
done
