#!/bin/bash
# Script de arranque de la VM de la aplicación (se ejecuta como root al crearla).
# Instala Docker, crea el usuario "deploy" con la llave pública que Jenkins usa
# y prepara /opt/safari. Es seguro volver a ejecutarlo.
set -eu
MD=http://metadata.google.internal/computeMetadata/v1/instance/attributes

command -v docker >/dev/null 2>&1 || curl -fsSL https://get.docker.com | sh
id deploy >/dev/null 2>&1 || useradd -m -s /bin/bash deploy
usermod -aG docker deploy

PUB="$(curl -fs -H 'Metadata-Flavor: Google' "$MD/deploy-pubkey" || true)"
if [ -n "$PUB" ]; then
  install -d -m 700 -o deploy -g deploy /home/deploy/.ssh
  printf '%s\n' "$PUB" > /home/deploy/.ssh/authorized_keys
  chown deploy:deploy /home/deploy/.ssh/authorized_keys
  chmod 600 /home/deploy/.ssh/authorized_keys
fi

install -d -o deploy -g deploy /opt/safari
