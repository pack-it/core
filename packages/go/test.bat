"%PACKIT_PACKAGE_PATH%\bin\go" build test.go
if ERRORLEVEL 1 exit /b %ERRORLEVEL%

for /f "usebackq delims=" %%A in (`test.exe`) do set "output=%%A"
if ERRORLEVEL 1 exit /b %ERRORLEVEL%

set "expected_output=Apparently calling C code is not supported with MSVC on Windows :("

if not "%output%" == "%expected_output%" (
    echo Test failed: test output '%output%' does not match the expected output
    exit /b 1
)
