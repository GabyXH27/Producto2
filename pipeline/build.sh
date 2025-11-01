#!/bin/bash

set -e # Sale inmediatamente si un comando falla

echo "Compilando el código..."
mvn clean install -DskipTests # Compila y omite las pruebas unitarias (se ejecutan en otro paso)

if [ $? -ne 0 ]; then
  echo "Error en la compilación."
  exit 1
fi

echo "Compilación exitosa."
# Puedes agregar aquí la creación de un artefacto (ej: un .jar o .war)
cp target/*.jar artifact.jar
echo "Artefacto creado: artifact.jar"