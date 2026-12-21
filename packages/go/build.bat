REM Configure bootstrap directory
set "GOROOT_BOOTSTRAP=%PACKIT_BUILD_DIR_PATH%\asset_%PACKIT_ARGS_BOOTSTRAP%\go"

REM Build go
cd src
call make.bat -v

if "%PACKIT_EXECUTE_BUILD_TEST%"=="1" call run.bat --no-rebuild -v

REM Install go
cd ..
mkdir "%PACKIT_PACKAGE_PATH%\bin" "%PACKIT_PACKAGE_PATH%\lib\go" "%PACKIT_PACKAGE_PATH%\share\doc\go"

xcopy "doc\*" "%PACKIT_PACKAGE_PATH%\share\doc\go\" /E /I
xcopy "api\*" "%PACKIT_PACKAGE_PATH%\lib\go\api\" /E /I
xcopy "bin\*" "%PACKIT_PACKAGE_PATH%\lib\go\bin\" /E /I
xcopy "lib\*" "%PACKIT_PACKAGE_PATH%\lib\go\lib\" /E /I
xcopy "misc\*" "%PACKIT_PACKAGE_PATH%\lib\go\misc\" /E /I
xcopy "pkg\*" "%PACKIT_PACKAGE_PATH%\lib\go\pkg\" /E /I
xcopy "src\*" "%PACKIT_PACKAGE_PATH%\lib\go\src\" /E /I
copy /y VERSION "%PACKIT_PACKAGE_PATH%\lib\go\VERSION"
copy /y go.env "%PACKIT_PACKAGE_PATH%\lib\go\go.env"

mklink "%PACKIT_PACKAGE_PATH%\bin\go.exe" "%PACKIT_PACKAGE_PATH%\lib\go\bin\go.exe"
mklink "%PACKIT_PACKAGE_PATH%\bin\gofmt.exe" "%PACKIT_PACKAGE_PATH%\lib\go\bin\gofmt.exe"

REM Remove unnecessary files
rmdir /s /q "%PACKIT_PACKAGE_PATH%\lib\go\src\debug\elf\testdata"
rmdir /s /q "%PACKIT_PACKAGE_PATH%\lib\go\src\debug\dwarf\testdata"
rmdir /s /q "%PACKIT_PACKAGE_PATH%\lib\go\src\runtime\pprof\testdata"
