#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
BIN=${BIN:-.}

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

expected='Person {name = "Winnie the Pooh", age = 7, weight = 20.5}'

# Часть 1: show -> файл -> read, содержимое файла и round-trip
"$BIN/Part1Write" "$tmp/p1.txt"
printf '%s\n' "$expected" > "$tmp/expected.txt"
diff -u "$tmp/expected.txt" "$tmp/p1.txt"
"$BIN/Part1Read" "$tmp/p1.txt" > "$tmp/out1.txt"
grep -qF "$expected" "$tmp/out1.txt"
grep -qF "p2 == p1" "$tmp/out1.txt"

# Часть 2: формат key = value, точное содержимое файла и round-trip
"$BIN/Part2Write" "$tmp/p2.txt"
printf 'name = "Winnie the Pooh"\nage = 7\nweight = 20.5\n' > "$tmp/expected_kv.txt"
diff -u "$tmp/expected_kv.txt" "$tmp/p2.txt"
"$BIN/Part2Read" "$tmp/p2.txt" > "$tmp/out2.txt"
grep -qF "$expected" "$tmp/out2.txt"
grep -qF "p2 == p1" "$tmp/out2.txt"

# Часть 2: строки в произвольном порядке, лишние пробелы и пустые строки
printf '\nweight =   20.5  \n\nname="Winnie the Pooh"\n  age = 7\n' > "$tmp/shuffled.txt"
"$BIN/Part2Read" "$tmp/shuffled.txt" > "$tmp/out3.txt"
grep -qF "$expected" "$tmp/out3.txt"
grep -qF "p2 == p1" "$tmp/out3.txt"

# Часть 2: отсутствующее поле и некорректное значение — ошибка, не падение
printf 'name = "Winnie the Pooh"\nage = 7\n' > "$tmp/missing.txt"
if "$BIN/Part2Read" "$tmp/missing.txt" > "$tmp/err1.txt" 2>&1; then
  echo "FAIL: expected error for missing weight" >&2; exit 1
fi
grep -qF "Missing field: weight" "$tmp/err1.txt"

printf 'name = "Winnie the Pooh"\nage = seven\nweight = 20.5\n' > "$tmp/bad.txt"
if "$BIN/Part2Read" "$tmp/bad.txt" > "$tmp/err2.txt" 2>&1; then
  echo "FAIL: expected error for bad age" >&2; exit 1
fi
grep -qF "Cannot parse field age" "$tmp/err2.txt"

echo "All tests passed"
