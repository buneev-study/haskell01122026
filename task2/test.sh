#!/bin/bash
set -e

echo "Compiling task2..."
ghc -Wall -fno-code Person.hs

run_test() {
    local test_name="$1"
    local expr="$2"
    local expected="$3"

    local actual
    actual=$(ghc -e "$expr" Person.hs)

    if [ "$actual" = "$expected" ]; then
        echo "PASS: $test_name ($actual)"
    else
        echo "FAIL: $test_name (expected: $expected, got: $actual)"
        exit 1
    fi
}

run_test "Task 2 - p1 fields" '(name p1, age p1, weight p1)' '("Winnie the Pooh",7,20.5)'
run_test "Task 2 - show p1" 'show p1' '"Person {name = \"Winnie the Pooh\", age = 7, weight = 20.5}"'
run_test "Task 2 - read round-trip" 'read (show p1) == p1' 'True'

echo -e "\nTask 2: All tests passed!"
