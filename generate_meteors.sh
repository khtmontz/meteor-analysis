#!/bin/bash

CANTIDAD=$((RANDOM % 500 + 500))
TIEMPO_ACTUAL=$(date -d "2025-12-01 02:00:00" +%s)

mkdir -p meteoros

for i in $(seq 1 $CANTIDAD); do
    SALTO=$((RANDOM % 120 + 1))
    TIEMPO_ACTUAL=$((TIEMPO_ACTUAL + SALTO))
    
    FECHA=$(date -d "@$TIEMPO_ACTUAL" "+%Y-%m-%d")
    HORA=$(date -d "@$TIEMPO_ACTUAL" "+%H:%M:%S")
    
    DURACION=$(awk -v min=0.1 -v max=5.0 'BEGIN{srand(); printf "%.1f", min+rand()*(max-min)}')
    ALTURA=$(awk -v min=10.0 -v max=90.0 'BEGIN{srand(); printf "%.1f", min+rand()*(max-min)}')
    AZIMUT=$(awk -v min=0.0 -v max=359.0 'BEGIN{srand(); printf "%.1f", min+rand()*(max-min)}')

    NOMBRE_ARCHIVO=$(printf "meteoros/meteor_%03d.txt" $i)
    
    echo "$FECHA, $HORA, $DURACION, $ALTURA, $AZIMUT" > "$NOMBRE_ARCHIVO"
done

echo "Generados $CANTIDAD archivos."
