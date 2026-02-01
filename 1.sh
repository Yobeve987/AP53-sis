total=0

while read linea; do
    producto=$(echo "$linea" | awk '{print $1}')
    cantidad=$(echo "$linea" | awk '{print $2}')
    precio=$(echo "$linea" | awk '{print $3}')

    # Stock bajo
    if [ "$cantidad" -lt 10 ]; then
        echo "ALERTA: Stock bajo en $producto ($cantidad unidades)"
    fi

    # Sumar al total
    valor=$((cantidad * precio))
    total=$((total + valor))

done < stock.txt

echo ""
echo "Valor total del inventario: $total €"
