#!/bin/bash

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PARENT_DIR="$(dirname "$SCRIPT_DIR")"

ENV_FILE="${NOMAD_ENV_FILE:-$PARENT_DIR/.env}"
NOMAD_VOLUMES=$(grep -E '^NOMAD_VOLUMES=' "$ENV_FILE" | cut -d= -f2- | tr -d "\"'")

dirs=$(find "$NOMAD_VOLUMES"/.volumes/fs/staging/*/*/raw/ -type d -mmin -1380 -exec dirname {} \; | sort --unique)
now=$(date)
echo "$now"

uploads=""
for i in $dirs
do
  :
  upload_id=$(echo $i | cut -d / -f 10)
  uploads="${uploads} ${upload_id}"
  echo $upload_id
done

echo $uploads
if [ ! -z "$uploads" ]; then
  docker exec  nomad_oasis_app nomad admin uploads process $uploads
fi


