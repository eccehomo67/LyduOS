#!/bin/bash

cols=40
rows=15
speed=0.12

# estados
WHITE=0
INFECTED=1

# puntos iniciales
x1=8; y1=5; dx1=1; dy1=1; s1=0
x2=25; y2=10; dx2=-1; dy2=-1; s2=0

points=2

draw() {
    clear

    for ((y=0; y<rows; y++)); do
        for ((x=0; x<cols; x++)); do

            if [[ $x -eq $x1 && $y -eq $y1 ]]; then
                if [[ $s1 -eq 0 ]]; then
                    echo -ne "\e[37m.\e[0m"
                else
                    echo -ne "\e[35m.\e[0m"
                fi

            elif [[ $x -eq $x2 && $y -eq $y2 ]]; then
                if [[ $s2 -eq 0 ]]; then
                    echo -ne "\e[37m.\e[0m"
                else
                    echo -ne "\e[35m.\e[0m"
                fi

            else
                echo -n " "
            fi

        done
        echo ""
    done

    echo "Points: $points"
}

move() {
    x1=$((x1 + dx1))
    y1=$((y1 + dy1))

    x2=$((x2 + dx2))
    y2=$((y2 + dy2))

    # rebote
    [[ $x1 -le 0 || $x1 -ge $cols ]] && dx1=$((dx1 * -1))
    [[ $y1 -le 0 || $y1 -ge $rows ]] && dy1=$((dy1 * -1))

    [[ $x2 -le 0 || $x2 -ge $cols ]] && dx2=$((dx2 * -1))
    [[ $y2 -le 0 || $y2 -ge $rows ]] && dy2=$((dy2 * -1))
}

spawn_white() {
    x1=$((RANDOM % cols))
    y1=$((RANDOM % rows))
    s1=0
    dx1=$((RANDOM % 2 * 2 - 1))
    dy1=$((RANDOM % 2 * 2 - 1))
}

spawn_infected() {
    x2=$((RANDOM % cols))
    y2=$((RANDOM % rows))
    s2=1
    dx2=$((RANDOM % 2 * 2 - 1))
    dy2=$((RANDOM % 2 * 2 - 1))
}

infect_decay() {
    # curación/muerte lenta aleatoria
    if [[ $s1 -eq 1 && $((RANDOM % 100)) -lt 2 ]]; then
        s1=0
    fi

    if [[ $s2 -eq 1 && $((RANDOM % 100)) -lt 2 ]]; then
        s2=0
    fi
}

collision() {
    if [[ $x1 -eq $x2 && $y1 -eq $y2 ]]; then

        # ⚪ + ⚪ → nace ⚪
        if [[ $s1 -eq 0 && $s2 -eq 0 ]]; then
            points=$((points + 1))
            spawn_white
        fi

        # 🟣 + 🟣 → nace 🟣
        if [[ $s1 -eq 1 && $s2 -eq 1 ]]; then
            points=$((points + 1))
            spawn_infected
        fi

        # ⚪ + 🟣 → contagio
        if [[ $s1 -ne $s2 ]]; then
            s1=1
            s2=1
        fi

    fi
}

while true; do
    move
    collision
    infect_decay
    draw
    sleep $speed
done
