#!/bin/bash

set -e

echo "Ejecutando pruebas de integración..."

# Ejemplo: ejecuta pruebas usando curl y verifica los códigos de respuesta
curl -s -o /dev/null -w "%{http_code}" http://localhost:8080/api/endpoint1 | grep 200
if [ $? -ne 0 ]; then
  echo "Error en la prueba de integración del endpoint1."
  exit 1
fi

curl -s -o /dev/null -w "%{http_code}" http://localhost:8080/api/endpoint2 | grep 200
if [ $? -ne 0 ]; then
  echo "Error en la prueba de integración del endpoint2."
  exit 1
fi

echo "Pruebas de integración completadas."