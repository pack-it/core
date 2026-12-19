#!/bin/sh

# Configure bootstrap directory
export GOROOT_BOOTSTRAP="$PACKIT_BUILD_DIR_PATH/asset_$PACKIT_ARGS_BOOTSTRAP/go"

# Build go
cd src
./make.bash -v

[ "${PACKIT_EXECUTE_BUILD_TEST}" = "1" ] && ./run.bash --no-rebuild -v

# Install go
cd ..
mkdir -p $PACKIT_PACKAGE_PATH/bin $PACKIT_PACKAGE_PATH/lib/go $PACKIT_PACKAGE_PATH/share/doc/go

cp -a doc/* "$PACKIT_PACKAGE_PATH/share/doc/go"
cp -a api bin lib misc pkg src "$PACKIT_PACKAGE_PATH/lib/go"
cp VERSION "$PACKIT_PACKAGE_PATH/lib/go/VERSION"
cp go.env "$PACKIT_PACKAGE_PATH/lib/go/go.env"

ln -s ../lib/go/bin/go "$PACKIT_PACKAGE_PATH/bin/go"
ln -s ../lib/go/bin/gofmt "$PACKIT_PACKAGE_PATH/bin/gofmt"

# Remove unnecessary files
rm -r "$PACKIT_PACKAGE_PATH/lib/go/src/debug/elf/testdata"
rm -r "$PACKIT_PACKAGE_PATH/lib/go/src/debug/dwarf/testdata"
rm -r "$PACKIT_PACKAGE_PATH/lib/go/src/debug/pe/testdata"
rm -r "$PACKIT_PACKAGE_PATH/lib/go/src/runtime/pprof/testdata"
rm "$PACKIT_PACKAGE_PATH/lib/go/src/all.bat"
rm "$PACKIT_PACKAGE_PATH/lib/go/src/all.rc"
rm "$PACKIT_PACKAGE_PATH/lib/go/src/clean.bat"
rm "$PACKIT_PACKAGE_PATH/lib/go/src/clean.rc"
rm "$PACKIT_PACKAGE_PATH/lib/go/src/make.bat"
rm "$PACKIT_PACKAGE_PATH/lib/go/src/make.rc"
rm "$PACKIT_PACKAGE_PATH/lib/go/src/race.bat"
rm "$PACKIT_PACKAGE_PATH/lib/go/src/run.bat"
rm "$PACKIT_PACKAGE_PATH/lib/go/src/run.rc"
