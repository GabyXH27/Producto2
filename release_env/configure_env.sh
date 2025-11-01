#!/bin/bash

set -e

echo "Configurando el entorno de liberación..."

# Ejemplo: espera a que la base de datos esté lista
until mysql -h "localhost" -u "usuario" -p"contraseña" -e "SELECT 1"; do
  echo "Esperando a la base de datos..."
  sleep 5
done

echo "Base de datos lista."

# Ejemplo: ejecuta scripts de configuración adicionales
./configure_app.sh

if [ $? -ne 0 ]; then
  echo "Error al configurar el entorno de liberación."
  exit 1
fi

echo "Entorno de liberación configurado."