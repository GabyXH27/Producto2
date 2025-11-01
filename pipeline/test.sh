#!/bin/bash

set -e

echo "Ejecutando pruebas unitarias..."
mvn test

if [ $? -ne 0 ]; then
  echo "Error en las pruebas unitarias."
  exit 1
fi

echo "Pruebas unitarias exitosas."