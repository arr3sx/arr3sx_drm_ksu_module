#!/system/bin/sh
MODDIR=${0%/*}
chcon u:object_r:graphics_device:s0 /dev/dri /dev/dri/card0 /dev/dri/controlD64 /dev/dri/renderD128 2>/dev/null || true
if [ -f "$MODDIR/system/vendor/lib64/libexynosdisplay.so" ]; then
    mount -o bind "$MODDIR/system/vendor/lib64/libexynosdisplay.so" /vendor/lib64/libexynosdisplay.so 2>/dev/null || true
    chcon u:object_r:vendor_file:s0 /vendor/lib64/libexynosdisplay.so 2>/dev/null || true
fi
