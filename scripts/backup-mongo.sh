#!/bin/bash

# Get the directory where the script is located and go to parent directory
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PARENT_DIR="$(dirname "$SCRIPT_DIR")"

ENV_FILE="${NOMAD_ENV_FILE:-$PARENT_DIR/.env}"
NOMAD_VOLUMES=$(grep -E '^NOMAD_VOLUMES=' "$ENV_FILE" | cut -d= -f2- | tr -d "\"'")

# Configuration
BACKUP_DIR="$NOMAD_VOLUMES/.volumes/mongo"
CONTAINER_NAME="nomad_oasis_mongo"
DATABASE_NAME="nomad_oasis_v1"

# Run mongodump
docker exec "$CONTAINER_NAME" mongodump -d "$DATABASE_NAME" -o "/backup"

# Log completion
echo "$(date): Backup completed for $DATABASE_NAME" >> "$PARENT_DIR/logs/backup.log"
