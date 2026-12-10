delta=1

hold=$(bc -l <<< "scale=5; $delta - 0.2 + 0.4 * $RANDOM / 32768")
sleep $(bc -l <<< "scale=5; 0.06 + 0.03 * $RANDOM / 32768")