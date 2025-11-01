#!/bin/bash

set -e

echo "Desplegando a Staging..."

# Ejemplo usando SSH y SCP (reemplaza con tu método de despliegue)
SSH_USER="usuario"
SSH_HOST="servidor-staging"
DEPLOY_PATH="/var/www/staging"

scp artifact.jar ${SSH_USER}@${SSH_HOST}:${DEPLOY_PATH}/
ssh ${SSH_USER}@${SSH_HOST} "sudo systemctl restart mi-aplicacion" # Reinicia la aplicación

if [ $? -ne 0 ]; then
  echo "Error en el despliegue a Staging."
  exit 1
fi

echo "Despliegue a Staging completado."