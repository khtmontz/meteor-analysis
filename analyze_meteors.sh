#!/bin/bash

cat meteoros/*.txt | sort > temporal.txt

TOTAL=$(wc -l < temporal.txt)

PRIMERA_LINEA=$(head -n 1 temporal.txt | cut -d',' -f1,2 | tr -d ',')
ULTIMA_LINEA=$(tail -n 1 temporal.txt | cut -d',' -f1,2 | tr -d ',')

INICIO=$(date -d "$PRIMERA_LINEA" +%s)
FIN=$(date -d "$ULTIMA_LINEA" +%s)

DIFERENCIA=$((FIN - INICIO))

PROMEDIO=$(echo "scale=2; $DIFERENCIA / ($TOTAL - 1)" | bc)

echo "Total events: $TOTAL" > stats.txt
echo "Average time between meteors: $PROMEDIO seconds" >> stats.txt

cat stats.txt
rm temporal.txt
