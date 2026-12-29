#!/bin/sh

g++ -L "$PACKIT_PACKAGE_PATH/lib" -I "$PACKIT_PACKAGE_PATH/include" -Wl,-rpath,"$PACKIT_PACKAGE_PATH/lib" test.cpp -o test -lfmt

output=$("./test")
expected_output="1970-01-01 00:00:00.000000 is the time to test this package"

if [ "$output" != "$expected_output" ]; then
    echo "Test failed: test output '$output' does not match the expected output"
    exit 1
fi
