#!/bin/bash
set -e

echo "Compiling utilities..."
cabal build all

bindir=$(mktemp -d)
cleanup() {
    rm -rf "$bindir"
}
trap cleanup EXIT

for exe in Part1Write Part1Read Part2Write Part2Read; do
    ln -s "$(cabal list-bin "$exe")" "$bindir/$exe"
done

BIN="$bindir" ./run_tests.sh
