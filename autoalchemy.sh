#!/bin/bash

# use ydotool for wayland
# use xdotool for x11

delta=3.2 #time between clicks
hold=$(bc -l <<< "scale=5; $delta - 0.2 + 0.4 * $RANDOM / 32768") #variation


point() {
    #ydotool mousemove --absolute $1 $2
    xdotool mousemove "$(($1 + RANDOM % 5 - 2))" "$(($2 + RANDOM % 5 - 2))"
    sleep $(bc -l <<< "scale=5; 0.26 + 0.03 * $RANDOM / 32768")
}

click() {
    #ydotool click 0x40
    xdotool mousedown 1
    sleep $(bc -l <<< "scale=5; 0.06 + 0.03 * $RANDOM / 32768") #time between button down and button up
    #ydotool click 0x80
    xdotool mouseup 1
    sleep $(bc -l <<< "scale=5; 0.06 + 0.03 * $RANDOM / 32768") #time after click
}


loop() {
    #find magic tab and click it, so i can look at inventory while calling the script
    point 1627 354
    click
    sleep $hold

    for((i = 0; i < ${1:-0}; i++)); do
        #find alchemy button and click it
        point 1456 565
        click
        #find first item and click it
        point 1461 400
        click
        sleep $hold
    done

    for((i = 0; i < ${2:-0}; i++)); do
        #find alchemy button and click it
        point 1456 565
        click
        #find second item and click it
        point 1504 400
        click
        sleep $hold
    done

    for((i = 0; i < ${3:-0}; i++)); do
        #find alchemy button and click it
        point 1456 565
        click
        #find third item and click it
        point 1545 400
        click
        sleep $hold
    done

    for((i = 0; i < ${4:-0}; i++)); do
        #find alchemy button and click it
        point 1456 565
        click
        #find fourth item and click it
        point 1590 400
        click
        sleep $hold
    done
}


loop "$@"