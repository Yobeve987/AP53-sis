dia_max=""
temp_max_global=-999

while read dia tmin tmax; do
    if [ -z "$dia" ]; then
        continue
    fi

    oscilacion=$(awk -v min="$tmin" -v max="$tmax" 'BEGIN { print max - min }')
    echo "$dia → Oscilación térmica: $oscilacion °C"

    if [ "$tmax" -gt "$temp_max_global" ]; then
        temp_max_global=$tmax
        dia_max=$dia
    fi

done < temperaturas.txt

echo ""
echo "El día más caluroso fue $dia_max con $temp_max_global °C"
