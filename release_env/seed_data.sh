#!/bin/bash

set -e

echo "Cargando datos iniciales..."

# Ejemplo: ejecuta un script SQL para cargar datos
mysql -h "localhost" -u "usuario" -p"contraseña" < seed_data.sql

if [ $? -ne 0 ]; then
  echo "Error al cargar los datos iniciales."
  exit 1
fi

echo "Datos iniciales cargados."