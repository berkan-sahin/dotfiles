#!/bin/bash

# A script to perform incremental backups using rsync

#set -o errexit
#set -o nounset
#set -o pipefail

readonly SOURCE_DIR="bsahin@donut.cs.bilkent.edu.tr:/mnt/compgen/homes/eilgun/biopim"
readonly BACKUP_DIR="/mnt/alkanlab-hdd/ecem-donut"
readonly DATETIME="$(date '+%Y-%m-%d_%H.%M.%S')"
readonly BACKUP_PATH="${BACKUP_DIR}/${DATETIME}"
readonly LATEST_LINK="${BACKUP_DIR}/latest"

mkdir -p "${BACKUP_DIR}"

rsync -av --delete \
  "${SOURCE_DIR}/" \
  --exclude=".cache" \
  --exclude=".local/share/Steam" \
  --exclude=".local/share/containers" \
  --exclude=".local/share/JetBrains" \
  --exclude="VirtualBox VMs" \
  --link-dest "${LATEST_LINK}" \
  "${BACKUP_PATH}"

rm -rf "${LATEST_LINK}"
ln -s "${BACKUP_PATH}" "${LATEST_LINK}"

