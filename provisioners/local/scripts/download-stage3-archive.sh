#!/bin/sh
set -euo pipefail

echo "Downloading stage3 archive..."

cache_dir="$BUILD_CACHE_DIR"
stage3_checksum="$OS_INSTALLATION_STAGE3_CHECKSUM"
stage3_url="$OS_INSTALLATION_STAGE3_URL"

stage3_orig_filename=$(basename "$stage3_url" | cut -d? -f1)
stage3_file_extension=$(echo $stage3_orig_filename | cut -d. -f2-)
stage3_file="$cache_dir/$stage3_checksum.$stage3_file_extension"

if [ ! -f "$stage3_file" ]; then
    echo "Downloading stage3 archive from $stage3_url..."

    stage3_tmp_file="$cache_dir/$stage3_orig_filename.tmp"
    echo "Saving stage3 archive to $stage3_tmp_file..."

    curl --verbose --no-progress-meter --location --output "$stage3_tmp_file" "$stage3_url" \
    && stage3_tmp_checksum=$(cat "$stage3_tmp_file" | sha256sum | cut -d' ' -f1) \
    && mv -v "$stage3_tmp_file" "$cache_dir/$stage3_tmp_checksum.$stage3_file_extension" \
    && echo "Finished: Downloading stage3 archive" \
    || (rm "$stage3_tmp_file" 2>/dev/null || true && echo "Failed: Downloading stage3 archive" >&2)
fi

if [ ! -f "$stage3_file" ]; then
    echo "Failed: Downloading stage3 archive" >&2
    exit 1
fi

echo "Finished: Downloading stage3 archive"
