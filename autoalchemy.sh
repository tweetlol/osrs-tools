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
        #find item 1 1 and click it
        point 1461 400
        click
        sleep $hold
    done

    for((i = 0; i < ${2:-0}; i++)); do
        #find alchemy button and click it
        point 1456 565
        click
        #find item 1 2 and click it
        point 1504 400
        click
        sleep $hold
    done

    for((i = 0; i < ${3:-0}; i++)); do
        #find alchemy button and click it
        point 1456 565
        click
        #find item 1 3 and click it
        point 1545 400
        click
        sleep $hold
    done

    for((i = 0; i < ${4:-0}; i++)); do
        #find alchemy button and click it
        point 1456 565
        click
        #find item 1 4 and click it
        point 1590 400
        click
        sleep $hold
    done

    for((i = 0; i < ${5:-0}; i++)); do
        #find alchemy button and click it
        point 1456 565
        click
        #find item 2 1 and click it
        point 1461 441
        click
        sleep $hold
    done

    for((i = 0; i < ${6:-0}; i++)); do
        #find alchemy button and click it
        point 1456 565
        click
        #find item 2 2 and click it
        point 1504 441
        click
        sleep $hold
    done

    for((i = 0; i < ${7:-0}; i++)); do
        #find alchemy button and click it
        point 1456 565
        click
        #find item 2 3 and click it
        point 1545 441
        click
        sleep $hold
    done

    for((i = 0; i < ${8:-0}; i++)); do
        #find alchemy button and click it
        point 1456 565
        click
        #find item 2 4 and click it
        point 1590 441
        click
        sleep $hold
    done

    for((i = 0; i < ${9:-0}; i++)); do
        #find alchemy button and click it
        point 1456 565
        click
        #find item 3 1 and click it
        point 1461 474
        click
        sleep $hold
    done

    for((i = 0; i < ${10:-0}; i++)); do
        #find alchemy button and click it
        point 1456 565
        click
        #find item 3 2 and click it
        point 1504 474
        click
        sleep $hold
    done

    for((i = 0; i < ${11:-0}; i++)); do
        #find alchemy button and click it
        point 1456 565
        click
        #find item 3 3 and click it
        point 1545 474
        click
        sleep $hold
    done

    for((i = 0; i < ${12:-0}; i++)); do
        #find alchemy button and click it
        point 1456 565
        click
        #find item 3 4 and click it
        point 1590 474
        click
        sleep $hold
    done

    for((i = 0; i < ${13:-0}; i++)); do
        #find alchemy button and click it
        point 1456 565
        click
        #find item 4 1 and click it
        point 1461 511
        click
        sleep $hold
    done

    for((i = 0; i < ${14:-0}; i++)); do
        #find alchemy button and click it
        point 1456 565
        click
        #find item 4 2 and click it
        point 1504 511
        click
        sleep $hold
    done

    for((i = 0; i < ${15:-0}; i++)); do
        #find alchemy button and click it
        point 1456 565
        click
        #find item 4 3 and click it
        point 1545 511
        click
        sleep $hold
    done

    for((i = 0; i < ${16:-0}; i++)); do
        #find alchemy button and click it
        point 1456 565
        click
        #find item 4 4 and click it
        point 1590 511
        click
        sleep $hold
    done
}


loop "$@"