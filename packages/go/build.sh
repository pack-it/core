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
