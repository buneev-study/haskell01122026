#!/bin/bash
set -e

echo "Compiling task4..."
cabal build

tmp=$(mktemp -d)
cleanup() {
    rm -rf "$tmp"
}
trap cleanup EXIT

expected='Person {name = "Winnie the Pooh", age = 7, weight = 20.5}'

echo "Running Task 4 - read round-trip p2 == p1"
printf '%s\n' "$expected" > "$tmp/person.txt"
cabal run -v0 main -- "$tmp/person.txt" > "$tmp/out.txt"
grep -qF "$expected" "$tmp/out.txt"
grep -qF "p2 == p1" "$tmp/out.txt"
echo "PASS: Task 4 - read round-trip p2 == p1"

echo "Running Task 4 - different person reported as p2 /= p1"
printf '%s\n' 'Person {name = "Someone", age = 1, weight = 2.0}' > "$tmp/other.txt"
cabal run -v0 main -- "$tmp/other.txt" > "$tmp/out2.txt"
grep -qF "p2 /= p1" "$tmp/out2.txt"
echo "PASS: Task 4 - different person reported as p2 /= p1"

echo -e "\nTask 4: All tests passed!"
