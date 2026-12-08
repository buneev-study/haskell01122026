#!/bin/bash
set -e

echo "Compiling task5..."
cabal build

tmp=$(mktemp -d)
cleanup() {
    rm -rf "$tmp"
}
trap cleanup EXIT

expected='Person {name = "Winnie the Pooh", age = 7, weight = 20.5}'

echo "Running Task 5 - write key = value file"
cabal run -v0 main -- "$tmp/p2.txt" > "$tmp/out.txt"
grep -qF "Written: " "$tmp/out.txt"
printf 'name = "Winnie the Pooh"\nage = 7\nweight = 20.5\n' > "$tmp/expected_kv.txt"
if diff -u "$tmp/expected_kv.txt" "$tmp/p2.txt"; then
    echo "PASS: Task 5 - file content equals key = value of p1"
else
    echo "FAIL: Task 5 - file content differs from key = value of p1"
    exit 1
fi

echo "Running Task 5 - read round-trip p2 == p1"
cabal run -v0 read -- "$tmp/p2.txt" > "$tmp/out2.txt"
grep -qF "$expected" "$tmp/out2.txt"
grep -qF "p2 == p1" "$tmp/out2.txt"
echo "PASS: Task 5 - read round-trip p2 == p1"

echo "Running Task 5 - shuffled lines, extra spaces and empty lines"
printf '\nweight =   20.5  \n\nname="Winnie the Pooh"\n  age = 7\n' > "$tmp/shuffled.txt"
cabal run -v0 read -- "$tmp/shuffled.txt" > "$tmp/out3.txt"
grep -qF "$expected" "$tmp/out3.txt"
grep -qF "p2 == p1" "$tmp/out3.txt"
echo "PASS: Task 5 - shuffled lines, extra spaces and empty lines"

echo "Running Task 5 - missing field reported"
printf 'name = "Winnie the Pooh"\nage = 7\n' > "$tmp/missing.txt"
if cabal run -v0 read -- "$tmp/missing.txt" > "$tmp/err1.txt" 2>&1; then
    echo "FAIL: Task 5 - expected error for missing weight"
    exit 1
fi
grep -qF "Missing field: weight" "$tmp/err1.txt"
echo "PASS: Task 5 - missing field reported"

echo "Running Task 5 - bad value reported"
printf 'name = "Winnie the Pooh"\nage = seven\nweight = 20.5\n' > "$tmp/bad.txt"
if cabal run -v0 read -- "$tmp/bad.txt" > "$tmp/err2.txt" 2>&1; then
    echo "FAIL: Task 5 - expected error for bad age"
    exit 1
fi
grep -qF "Cannot parse field age" "$tmp/err2.txt"
echo "PASS: Task 5 - bad value reported"

echo -e "\nTask 5: All tests passed!"
