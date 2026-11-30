#!/bin/bash
set -e

mkdir -p /data

if [ ! -f /data/spain-latest.osrm ]; then
  echo "Descargando mapa procesado de Espana..."
  /bin/busybox wget -O /data/spain.tar.gz "$MAP_URL"
  echo "Descomprimiendo archivos..."
  tar -xzf /data/spain.tar.gz -C /data
  rm /data/spain.tar.gz
  echo "Mapa listo."
fi

echo "Iniciando servidor OSRM..."
exec osrm-routed --algorithm mld --ip :: --port 5000 --max-table-size 10000 /data/spain-latest.osrm

