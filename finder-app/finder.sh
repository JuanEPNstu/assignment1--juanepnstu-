#!/bin/bash

filesdir=$1
searchstr=$2

error1='Faltan parametros, deberian ir en este orden\n1)ruta a un directorio\n2)cadena a ser buscada en el directorio'


if [[ -z "$filesdir" || -z "$searchstr" ]]; then

	par='Se esperan 2 argumento pero se recibio 0'
	if [[ ! -z "$filesdir" || ! -z "$searchstr" ]]; then

		par='Se esperan 2 argumentos pero se recibio 1'

	fi
	echo "$par"
	echo -e  "$error1"
	exit 1

fi	



if [ ! -d "$filesdir" ]; then
	echo "El primer parámetro, debe ser un directorio. Ingresalo nuevamente."
	exit 1

fi



var=$(ls $filesdir | wc -l )
var2=$(grep -r $searchstr $filesdir | wc -l)

echo "The number of files are $var and the number of matching lines are $var2"

