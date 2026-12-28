#!/bin/sh

# SSH only accepts keys, see README
if [ ! -s "$TARGET_DIR/root/.ssh/authorized_keys" ]; then
    echo "WARNING: no rootfs_overlay/root/.ssh/authorized_keys, connecting with SSH won't be possible" >&2
fi
