#!/bin/bash
set -e

mkdir -p /data

if [ ! -f /data/spain-latest.osrm ]; then
  echo "Descargando mapa procesado de Espana..."
  python3 -c "import os, urllib.request; urllib.request.urlretrieve(os.environ['MAP_URL'], '/data/spain.tar.gz')"
  echo "Descomprimiendo archivos..."
  tar -xzf /data/spain.tar.gz -C /data
  rm /data/spain.tar.gz
  echo "Mapa listo."
fi

echo "Iniciando servidor OSRM..."
exec osrm-routed --algorithm mld --max-table-size 10000 /data/spain-latest.osrm
