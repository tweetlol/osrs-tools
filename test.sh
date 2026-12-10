delta=1.1

hold=$(bc -l <<< "scale=5; $delta - 0.2 + 0.4 * $RANDOM / 32768")
echo $(bc -l <<< "scale=5; $delta - 0.2 + 0.4 * $RANDOM / 32768")