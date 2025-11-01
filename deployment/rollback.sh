#!/bin/bash

set -e

echo "Realizando rollback..."

# Ejemplo: revierte a la versión anterior desplegando un paquete anterior
# Esto es un ejemplo muy simplificado y deberías adaptarlo a tu estrategia de rollback
SSH_USER="usuario"
SSH_HOST="servidor-produccion"
DEPLOY_PATH="/var/www/produccion"
PREVIOUS_VERSION="deploy_v1.tar.gz"

scp ${PREVIOUS_VERSION} ${SSH_USER}@${SSH_HOST}:${DEPLOY_PATH}/
ssh ${SSH_USER}@${SSH_HOST} "cd ${DEPLOY_PATH} && tar -xzvf ${PREVIOUS_VERSION} && sudo systemctl restart mi-aplicacion"

if [ $? -ne 0 ]; then
  echo "Error al realizar el rollback."
  exit 1
fi

echo "Rollback completado."