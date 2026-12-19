#!/usr/bin/env bash
# Refactored from the host's /home/user/data/mapillary/get_msls.sh.
# The link-list file is intentionally external; do not commit signed/private URLs.
set -euo pipefail

MSLS_ROOT="${MSLS_ROOT:-../data/mapillary}"
MSLS_ROOT="$(mkdir -p "$MSLS_ROOT" && cd "$MSLS_ROOT" && pwd)"
LINKS_FILE="${MSLS_LINKS_FILE:-$MSLS_ROOT/msls_links.txt}"

if [[ ! -f "$LINKS_FILE" ]]; then
  printf 'MSLS link list not found: %s\n' "$LINKS_FILE" >&2
  printf 'Set MSLS_LINKS_FILE to the locally obtained msls_links.txt.\n' >&2
  exit 2
fi

partial_archive=""
cleanup_partial() {
  if [[ -n "$partial_archive" ]]; then
    rm -f -- "$partial_archive"
  fi
}
trap cleanup_partial EXIT

# The discovered host script used lines 2 through 7 of msls_links.txt.
for line_number in 2 3 4 5 6 7; do
  url="$(sed -n "${line_number}p" "$LINKS_FILE")"
  if [[ -z "$url" ]]; then
    printf 'No URL found at line %s of %s\n' "$line_number" "$LINKS_FILE" >&2
    exit 2
  fi

  archive="$MSLS_ROOT/msls_volume_${line_number}.zip"
  partial_archive="${archive}.part"
  if [[ -e "$archive" || -e "$partial_archive" ]]; then
    printf 'Refusing to overwrite existing archive or partial file: %s\n' "$archive" >&2
    exit 2
  fi

  printf 'Downloading MSLS archive from link-list line %s\n' "$line_number"
  curl --fail --location --retry 3 --output "$partial_archive" "$url"
  mv -- "$partial_archive" "$archive"
  partial_archive=""

  # Match the original helper: extract only the required city folders.
  # -n protects any files already present; downloaded archives are retained.
  unzip -n "$archive" '*/cph/*' '*/sf/*' -d "$MSLS_ROOT"
done

printf 'Finished. Expected validation tree: %s/train_val/{cph,sf}\n' "$MSLS_ROOT"
