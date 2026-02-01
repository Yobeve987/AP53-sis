declare -A contador

while read archivo; do
    extension=$(echo "$archivo" | awk -F. '{print $NF}')

    if [[ "$archivo" != *.* ]]; then
        echo "ADVERTENCIA: El archivo '$archivo' no tiene extensión"
        continue
    fi

    if [ "$extension" = "$archivo" ]; then
        echo "ADVERTENCIA: El archivo '$archivo' no tiene extensión"
        continue
    fi

    contador[".$extension"]=$((contador[".$extension"] + 1))

done < archivos.txt

echo ""
echo "Resumen de extensiones:"
for ext in "${!contador[@]}"; do
    echo "Hay ${contador[$ext]} archivos $ext"
done
