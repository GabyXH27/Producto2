#!/bin/bash

set -e

echo "Desplegando a Producción..."

# Ejemplo usando SSH y SCP (reemplaza con tu método de despliegue)
SSH_USER="usuario"
SSH_HOST="servidor-produccion"
DEPLOY_PATH="/var/www/produccion"

scp deploy.tar.gz ${SSH_USER}@${SSH_HOST}:${DEPLOY_PATH}/
ssh ${SSH_USER}@${SSH_HOST} "cd ${DEPLOY_PATH} && tar -xzvf deploy.tar.gz && sudo systemctl restart mi-aplicacion"

if [ $? -ne 0 ]; then
  echo "Error en el despliegue a Producción."
  exit 1
fi

echo "Despliegue a Producción completado."