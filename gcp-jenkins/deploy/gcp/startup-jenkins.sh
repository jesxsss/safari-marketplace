#!/bin/bash
# Script de arranque de la VM de Jenkins: instala Docker y git.
set -eu
command -v docker >/dev/null 2>&1 || curl -fsSL https://get.docker.com | sh
apt-get install -y --no-install-recommends git
