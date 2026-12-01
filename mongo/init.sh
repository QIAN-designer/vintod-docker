#!/bin/bash
set -e

DB_NAME="${MONGO_INITDB_DATABASE:-vintod_db}"
AUTH_ARGS=()

if [ -n "$MONGO_INITDB_ROOT_USERNAME" ] && [ -n "$MONGO_INITDB_ROOT_PASSWORD" ]; then
  AUTH_ARGS=(--username "$MONGO_INITDB_ROOT_USERNAME" --password "$MONGO_INITDB_ROOT_PASSWORD" --authenticationDatabase admin)
fi

for file in /docker-entrypoint-initdb.d/*.json; do
  [ -e "$file" ] || continue
  collection=$(basename "$file" .json)
  echo "Importando colección '$collection' en '$DB_NAME'..."
  mongoimport "${AUTH_ARGS[@]}" --db "$DB_NAME" --collection "$collection" --file "$file" --jsonArray
done
