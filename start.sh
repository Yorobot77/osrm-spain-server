#!/bin/bash
set -e

if [ ! -f /data/spain-latest.osrm ]; then
  echo "Descargando mapa procesado de Espana..."
  curl -L "$MAP_URL" -o /data/spain.tar.gz
  echo "Descomprimiendo archivos..."
  tar -xzf /data/spain.tar.gz -C /data
  rm /data/spain.tar.gz
  echo "Mapa listo en el volumen."
fi

echo "Iniciando servidor OSRM..."
exec osrm-routed --algorithm mld --max-table-size 10000 /data/spain-latest.osrm
