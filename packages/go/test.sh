#!/bin/sh

# Compile test.go
"$PACKIT_PACKAGE_PATH/bin/go" build test.go

output=$("./test")
expected_output="Apparently calling C code is not supported with MSVC :("

if [ "$output" != "$expected_output" ]; then
    echo "Test failed: test output '$output' does not match the expected output"
    exit 1
fi

# Compile cgo_test.go
"$PACKIT_PACKAGE_PATH/bin/go" build cgo_test.go

output=$("./test")
expected_output="Let's see if calling C code actually works :O
Writing C inside Go code???"

if [ "$output" != "$expected_output" ]; then
    echo "Test failed: test output does not match the expected output:"
    echo "$output"
    exit 1
fi
