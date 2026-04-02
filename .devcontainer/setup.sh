#!/bin/bash
# ============================================================
# Setup script for GameplayFootball on GitHub Codespaces
# This runs automatically when the Codespace is created
# ============================================================
set -e

echo "============================================"
echo "  GameplayFootball - Setup en Codespaces"
echo "============================================"

# 1. Install build dependencies
echo ""
echo "[1/4] Instalando dependencias..."
apt-get update
apt-get install -y \
  cmake build-essential \
  libgl1-mesa-dev libglu1-mesa-dev mesa-utils \
  libsdl2-dev libsdl2-image-dev libsdl2-ttf-dev libsdl2-gfx-dev \
  libopenal-dev libboost-all-dev \
  libsqlite3-dev \
  xvfb x11vnc novnc websockify

echo "Dependencias instaladas OK"

# 2. Copy data files into build directory
echo ""
echo "[2/4] Preparando archivos de datos..."
mkdir -p build
cp -r data/* build/
echo "Datos copiados OK"

# 3. Compile the game
echo ""
echo "[3/4] Compilando el juego..."
cd build
cmake .. -DCMAKE_BUILD_TYPE=Release
make -j$(nproc)
echo "Compilacion completada OK"
cd ..

# 4. Start virtual display + noVNC
echo ""
echo "[4/4] Iniciando pantalla virtual (noVNC)..."
bash .devcontainer/start-display.sh &

echo ""
echo "============================================"
echo "  TODO LISTO!"
echo "============================================"
echo ""
echo "Para jugar:"
echo "  1. Haz clic en el puerto reenviado 'noVNC' arriba"
echo "  2. O abre: http://localhost:6080/vnc.html"
echo "  3. Haz clic en 'Connect'"
echo "  4. En la terminal, ejecuta:"
echo "     cd build && LIBGL_ALWAYS_SOFTWARE=1 ./gameplayfootball"
echo ""
