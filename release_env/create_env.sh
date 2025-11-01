#!/bin/bash

set -e

echo "Creando el entorno de liberación..."

# Ejemplo usando Docker Compose (reemplaza con tu método de creación de entorno)
docker-compose -f docker-compose.yml up -d

if [ $? -ne 0 ]; then
  echo "Error al crear el entorno de liberación."
  exit 1
fi

echo "Entorno de liberación creado."