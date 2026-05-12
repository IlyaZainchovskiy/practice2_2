#!/bin/sh
set -e

# Allow simple service selection:
# - default: api (npm start)
# - worker: npm run worker
# - api: npm start
# - any custom args: exec provided command
if [ "$1" = "worker" ]; then
  shift
  exec npm run worker "$@"
elif [ "$1" = "api" ]; then
  shift
  exec npm start "$@"
elif [ "$#" -gt 0 ]; then
  exec "$@"
else
  exec npm start
fi
