REM Call vcvarsall.bat to initialize MSVC build environment
call "%PACKIT_VCVARSALL%" %PACKIT_VCVARSALL_ARCH% %PACKIT_OUTPUTS% >&3

cl /EHs /utf-8 /I "%PACKIT_PACKAGE_PATH%\include" test.cpp /Fe:test.exe /link /LIBPATH:"%PACKIT_PACKAGE_PATH%\lib" fmt.lib %PACKIT_OUTPUTS% >&3 2>&3
if ERRORLEVEL 1 exit /b %ERRORLEVEL%

.\test.exe > .\output_file
if ERRORLEVEL 1 exit /b %ERRORLEVEL%

set /p "output=" < ".\output_file"
set "expected_output=1970-01-01 00:00 is the time to test this package"

if not "%output%" == "%expected_output%" (
    echo Test failed: test result '%output%' does not match the expected result
    exit /b 1
)
