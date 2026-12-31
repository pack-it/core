#!/bin/sh

# Copy the configs to the destination
if [ ! -e "$PACKIT_PREFIX_PATH/etc/request-key.conf.d" ]; then
    mkdir "$PACKIT_PREFIX_PATH/etc/request-key.conf.d"
    cp -r "$PACKIT_PACKAGE_PATH/.external/request-key.conf.d/." "$PACKIT_PREFIX_PATH/etc/request-key.conf.d/"
fi
if [ ! -e "$PACKIT_PREFIX_PATH/etc/keyutils" ]; then
    mkdir "$PACKIT_PREFIX_PATH/etc/keyutils"
    cp -r "$PACKIT_PACKAGE_PATH/.external/keyutils/." "$PACKIT_PREFIX_PATH/etc/keyutils/"
fi
if [ ! -e "$PACKIT_PREFIX_PATH/etc/request-key.conf" ]; then
    cp -r "$PACKIT_PACKAGE_PATH/.external/request-key.conf" "$PACKIT_PREFIX_PATH/etc/request-key.conf"
fi
