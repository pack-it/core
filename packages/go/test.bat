"%PACKIT_PACKAGE_PATH%\bin\go" build test.go
if ERRORLEVEL 1 exit /b %ERRORLEVEL%

.\test.exe > .\output.txt
if ERRORLEVEL 1 exit /b %ERRORLEVEL%

(
    echo Let's see if calling C code actually works :O
    echo Writing C inside Go code???
) > expected_output.txt

fc output.txt expected_output.txt > nul
if ERRORLEVEL 1 (
    echo Test failed: test output does not match the expected output:
    type output.txt
    exit /b 1
)
