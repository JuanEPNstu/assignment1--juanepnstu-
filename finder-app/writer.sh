#!/bin/bash

writefile=$1
writestr=$2

error1='Faltan parametros, deberian ir en este orden\n1)ruta a un archivo a ser modificado o creado\n2)cadena a introducir en el archivo del primer argumento'


if [[ -z "$writefile" || -z "$writestr" ]]; then

        par='Se esperan 2 argumento pero se recibio 0'
        if [[ ! -z "$writefile" || ! -z "$writestr" ]]; then

                par='Se esperan 2 argumentos pero se recibio 1'

        fi
        echo "$par"
        echo -e  "$error1"
        exit 1

fi



(mkdir -p "$(dirname "$writefile")")
if touch "$writefile"; then
	echo "Se creo el archivo correctamente"

else
	echo "No se pudo crear el archivo"
	exit 1
fi


(echo "$writestr" > "$writefile")


