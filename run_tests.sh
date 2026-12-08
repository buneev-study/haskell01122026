#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

expected='Person {name = "Winnie the Pooh", age = 7, weight = 20.5}'

# Часть 1: show -> файл -> read, содержимое файла и round-trip
./Part1Write "$tmp/p1.txt"
printf '%s\n' "$expected" > "$tmp/expected.txt"
diff -u "$tmp/expected.txt" "$tmp/p1.txt"
./Part1Read "$tmp/p1.txt" > "$tmp/out1.txt"
grep -qF "$expected" "$tmp/out1.txt"
grep -qF "p2 == p1" "$tmp/out1.txt"

echo "All tests passed"
