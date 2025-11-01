#!/bin/bash

set -e

echo "Creando paquete de despliegue..."

# Ejemplo: crea un archivo .tar.gz con el artefacto y scripts de configuración
tar -czvf deploy.tar.gz artifact.jar config/

if [ $? -ne 0 ]; then
  echo "Error al crear el paquete de despliegue."
  exit 1
fi

echo "Paquete de despliegue creado: deploy.tar.gz"