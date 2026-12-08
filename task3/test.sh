#!/bin/bash
set -e

echo "Compiling task3..."
cabal build

tmp=$(mktemp -d)
cleanup() {
    rm -rf "$tmp"
}
trap cleanup EXIT

expected='Person {name = "Winnie the Pooh", age = 7, weight = 20.5}'

echo "Running Task 3 - write p1 via show"
cabal run -v0 main -- "$tmp/person.txt" > "$tmp/out.txt"
grep -qF "Written: " "$tmp/out.txt"
printf '%s\n' "$expected" > "$tmp/expected.txt"
if diff -u "$tmp/expected.txt" "$tmp/person.txt"; then
    echo "PASS: Task 3 - file content equals show p1"
else
    echo "FAIL: Task 3 - file content differs from show p1"
    exit 1
fi

echo "Running Task 3 - usage error on extra arguments"
if cabal run -v0 main -- "$tmp/a.txt" "$tmp/b.txt" > "$tmp/err.txt" 2>&1; then
    echo "FAIL: Task 3 - expected usage error for two arguments"
    exit 1
fi
grep -qF "Usage:" "$tmp/err.txt"
echo "PASS: Task 3 - usage error on extra arguments"

echo -e "\nTask 3: All tests passed!"
