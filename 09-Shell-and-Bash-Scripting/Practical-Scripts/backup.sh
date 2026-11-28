#!/usr/bin/env bash
set -euo pipefail

# Usage: ./backup.sh SOURCE_DIRECTORY DESTINATION_DIRECTORY
if [[ "$#" -ne 2 ]]; then
  echo "Usage: $0 SOURCE_DIRECTORY DESTINATION_DIRECTORY" >&2
  exit 1
fi

source_dir="$1"
destination_dir="$2"

if [[ ! -d "$source_dir" ]]; then
  echo "Source directory does not exist: $source_dir" >&2
  exit 1
fi

mkdir -p -- "$destination_dir"
timestamp="$(date +%Y%m%d-%H%M%S)"
archive="$destination_dir/backup-$timestamp.tar.gz"

tar -czf "$archive" -C "$(dirname "$source_dir")" "$(basename "$source_dir")"
printf 'Backup created: %s\n' "$archive"
