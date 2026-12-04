#!/usr/bin/env bash
set -e

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd -- "$SCRIPT_DIR/../.." && pwd)"
cd "$ROOT_DIR"

OUT_DIR="pret_comparison"
mkdir -p "$OUT_DIR"

fetch_remote() {
    local name=$1
    local url=$2
    echo "-> Checking/fetching $name ($url)..."
    if ! git remote get-url "$name" >/dev/null 2>&1; then
        git remote add "$name" "$url"
    fi
    git fetch "$name" master --depth=1
}

echo "1. Fetching upstream pret repositories..."
fetch_remote "pokeyellow" "https://github.com/pret/pokeyellow.git"
fetch_remote "pokered" "https://github.com/pret/pokered.git"

echo "2. Comparing PokeMagenta against pokeyellow/master..."
git diff --name-status pokeyellow/master HEAD > "$OUT_DIR/vs_pokeyellow_files.txt"
git diff --stat pokeyellow/master HEAD > "$OUT_DIR/vs_pokeyellow_stats.txt"

echo "3. Generating ASM/script patch vs pokeyellow (excluding binary graphics/audio)..."
git diff pokeyellow/master HEAD -- . \
    ':(exclude)*.png' ':(exclude)*.2bpp' ':(exclude)*.1bpp' \
    ':(exclude)*.lz' ':(exclude)*.bin' ':(exclude)*.blk' \
    > "$OUT_DIR/vs_pokeyellow_code.patch"

echo "4. Comparing PokeMagenta against pokered/master..."
git diff --name-status pokered/master HEAD > "$OUT_DIR/vs_pokered_files.txt"

echo "========================================="
echo "Done! Results saved in $(pwd)/$OUT_DIR/"
echo "  - vs_pokeyellow_files.txt"
echo "  - vs_pokeyellow_stats.txt"
echo "  - vs_pokeyellow_code.patch"
echo "  - vs_pokered_files.txt"
echo "========================================="
