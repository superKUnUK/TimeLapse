#!/usr/bin/env bash
set -euo pipefail

# Configure the destination and credentials outside this script, e.g. via
# environment variables or a protected credentials file. Never commit secrets.
: "${TL_UPLOAD_HOST:?Set TL_UPLOAD_HOST in the environment}"
: "${TL_UPLOAD_USER:?Set TL_UPLOAD_USER in the environment}"
: "${TL_UPLOAD_PASSWORD:?Set TL_UPLOAD_PASSWORD in the environment}"
: "${TL_UPLOAD_DEST:?Set TL_UPLOAD_DEST in the environment}"

source_dir="${1:-/home/pi/pictures/$(date --date='yesterday' +'%d_%m_%Y')}"

if [[ ! -d "$source_dir" ]]; then
  printf 'Source directory does not exist: %s\n' "$source_dir" >&2
  exit 1
fi

# Explicitly uploads only. Does not delete local originals.
ncftpput -vR -u "$TL_UPLOAD_USER" -p "$TL_UPLOAD_PASSWORD" \
  "$TL_UPLOAD_HOST" "$TL_UPLOAD_DEST" "$source_dir"
