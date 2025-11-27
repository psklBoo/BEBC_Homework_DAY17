#!/bin/sh
set -e
echo "Waiting for Postgres..."
until pg_isready -h "$DATABASE_HOST" -p "$DATABASE_PORT" -U "$DATABASE_USER"; do
  sleep 2
done
echo "Postgres is ready!"
exec "$@"