#!/bin/sh

"$PACKIT_PACKAGE_PATH/bin/bison" test.y

# Compile test.tab.c
gcc test.tab.c -o test 2>&3

# Test valid input
output=$(echo "(-1 + 2) + 2 * 3" | "./test")
expected_output="7"
if [ "$output" != "$expected_output" ]; then
    echo "Test failed: test output '$output' does not match the expected output '$expected_output'"
    exit 1
fi

# Test invalid input
output=$(echo "invalid" | "./test")
expected_output="Invalid expression"
if [ "$output" != "$expected_output" ]; then
    echo "Test failed: test output '$output' does not match the expected output '$expected_output'"
    exit 1
fi
