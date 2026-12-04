#!/bin/bash
# Rebuilds lib/libfpc1080_jni.so from the stock IM-A900S S0223237 firmware.
#
# The stock CrucialTec matcher (system/lib/libfpc1080_jni.so, sha256 94b4f270...cbab3)
# was built for KitKat as a JNI library. The fingerprint HAL only calls its CS_*
# C entry points. Three DT_NEEDED entries cannot be loaded from the vendor
# partition and are not needed by the CS_* code:
#  - libnativehelper.so: no symbol of it is imported,
#  - libstdc++.so: no symbol of it is imported (the engine carries its own STL),
#  - libjnigraphics.so: only AndroidBitmap_* are imported, used by the JNI
#    capture functions; libfpc1080bmp.so provides failing stubs for them.
# The edit is done in place (patch_needed.py): only the dynamic section entries
# and the one library name in .dynstr change, the layout stays the same.
#   patch_engine.sh <stock libfpc1080_jni.so>
set -e
cd "$(dirname "$0")"
IN=${1:?stock libfpc1080_jni.so}
echo "94b4f27030526e67c16c3ffd4ebc5cc3384efda12da5c4d087c633db919cbab3  $IN" | sha256sum -c - >/dev/null \
	|| { echo "unexpected input: $(sha256sum "$IN")"; exit 1; }
mkdir -p lib
cp "$IN" lib/libfpc1080_jni.so
python3 patch_needed.py lib/libfpc1080_jni.so remove:libnativehelper.so remove:libstdc++.so \
	rename:libjnigraphics.so=libfpc1080bmp.so
readelf -d lib/libfpc1080_jni.so | grep NEEDED
sha256sum lib/libfpc1080_jni.so
