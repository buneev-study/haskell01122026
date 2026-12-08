#!/bin/bash
set -e

echo "Compiling task1..."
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

run_test "Task 1 - named fields" 'name (Person "A" 1 2.5)' '"A"'
run_test "Task 1 - derived Show" 'show (Person "A" 1 2.5)' '"Person {name = \"A\", age = 1, weight = 2.5}"'
run_test "Task 1 - derived Read" 'show (read (show (Person "A" 1 2.5)) :: Person)' '"Person {name = \"A\", age = 1, weight = 2.5}"'
run_test "Task 1 - derived Eq" 'Person "A" 1 2.5 == read (show (Person "A" 1 2.5))' 'True'

echo -e "\nTask 1: All tests passed!"
