#!/bin/sh
SERVER_DIR="/home/steam/Steam/steamapps/common/NuclearOptionServer"

cd "$SERVER_DIR" || exit 1


exec ./run_bepinex.sh NuclearOptionServer.x86_64 -limitframerate 144