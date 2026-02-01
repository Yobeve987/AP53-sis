if [ -z "$1" ]; then
    read -p "Introduce el usuario a buscar: " usuario
else
    usuario=$1
fi

contador_usuario=0
antes_8=0

while read linea; do
    user=$(echo "$linea" | awk '{print $1}')
    hora=$(echo "$linea" | awk '{print $2}')
    hh=$(echo "$hora" | awk -F: '{print $1}')

    # Contar conexiones del usuario
    if [ "$user" = "$usuario" ]; then
        contador_usuario=$((contador_usuario + 1))
    fi

    # Conexiones antes de las 08:00
    if [ "$hh" -lt 8 ]; then
        antes_8=$((antes_8 + 1))
    fi

done < accesos.txt

echo "El usuario '$usuario' se conectó $contador_usuario veces"
echo "Usuarios conectados antes de las 08:00: $antes_8"
