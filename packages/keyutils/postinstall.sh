#!/bin/sh

# Copy the configs to the destination
if [ ! -e "$PACKIT_PREFIX_PATH/etc/request-key.conf" ]; then
    cp -r "$PACKIT_PACKAGE_PATH/.external/request-key.conf" "$PACKIT_PREFIX_PATH/etc/request-key.conf"
fi
if [ ! -e "$PACKIT_PREFIX_PATH/etc/request-key.conf.d" ]; then
    cp -r "$PACKIT_PACKAGE_PATH/.external/request-key.conf.d" "$PACKIT_PREFIX_PATH/etc/request-key.conf.d"
fi
if [ ! -e "$PACKIT_PREFIX_PATH/etc/keyutils" ]; then
    cp -r "$PACKIT_PACKAGE_PATH/.external/keyutils" "$PACKIT_PREFIX_PATH/etc/keyutils"
fi
