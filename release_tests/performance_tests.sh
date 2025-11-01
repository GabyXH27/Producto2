#!/bin/bash

set -e

echo "Ejecutando pruebas de rendimiento..."

# Ejemplo usando Apache Benchmark (ab)
ab -n 100 -c 10 http://localhost:8080/api/endpoint1

if [ $? -ne 0 ]; then
  echo "Error en las pruebas de rendimiento."
  exit 1
fi

echo "Pruebas de rendimiento completadas."
# Puedes agregar aquí lógica para analizar los resultados y determinar si cumplen con los umbrales