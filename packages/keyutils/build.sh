#!/bin/sh

# Replace request-key.conf paths with PACKIT_PREFIX_PATH
sed -i "s|/sbin/key|$PACKIT_PREFIX_PATH/active/keyutils/bin/key|g" request-key.conf
sed -i "s|/bin/key|$PACKIT_PREFIX_PATH/active/keyutils/bin/key|g" request-key.conf
sed -i "s|/usr/share/keyutils|$PACKIT_PREFIX_PATH/active/keyutils/share/key|g" request-key.conf

make -j $PACKIT_BUILD_JOBS_COUNT PREFIX="$PACKIT_PACKAGE_PATH" \
    BINDIR="$PACKIT_PACKAGE_PATH/bin" \
    SBINDIR="$PACKIT_PACKAGE_PATH/bin" \
    SHAREDIR="$PACKIT_PACKAGE_PATH/share/keyutils" \
    MANDIR="$PACKIT_PACKAGE_PATH/share/man" \
    INCLUDEDIR="$PACKIT_PACKAGE_PATH/include" \
    LIBDIR="$PACKIT_PACKAGE_PATH/lib" \
    USRLIBDIR="$PACKIT_PACKAGE_PATH/lib" \
    ETCDIR="$PACKIT_PREFIX_PATH/etc" # Use Packit etc dir during build

[ "$PACKIT_EXECUTE_BUILD_TEST" = "1" ] && make test -j $PACKIT_BUILD_JOBS_COUNT

make install PREFIX="$PACKIT_PACKAGE_PATH" \
    BINDIR="$PACKIT_PACKAGE_PATH/bin" \
    SBINDIR="$PACKIT_PACKAGE_PATH/bin" \
    SHAREDIR="$PACKIT_PACKAGE_PATH/share/keyutils" \
    MANDIR="$PACKIT_PACKAGE_PATH/share/man" \
    INCLUDEDIR="$PACKIT_PACKAGE_PATH/include" \
    LIBDIR="$PACKIT_PACKAGE_PATH/lib" \
    USRLIBDIR="$PACKIT_PACKAGE_PATH/lib" \
    ETCDIR="$PACKIT_PACKAGE_PATH/.external/etc" # Use etc dir inside package for install
