#!/bin/bash

echo "========================================="
echo "REPORTE DEL SISTEMA - $(date)"
echo "========================================="

# Nombre del host
echo "Host: $(hostname)"

# Número de usuarios conectados
echo "Usuarios conectados:"
who | wc -l

# Espacio en disco (partición /)
echo "Espacio en disco (partición /):"
df -h / | tail -n 1

# Memoria RAM
echo "Memoria RAM:"
free -h | grep -E "Mem|Swap"

# Número de contenedores Docker activos
if command -v docker >/dev/null 2>&1; then
  echo "Contenedores Docker activos:"
  docker ps -q | wc -l
else
  echo "Docker no está instalado. Contenedores activos: 0"
fi

echo "========================================="
echo
