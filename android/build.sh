#!/bin/bash
# Needs: javac, aapt, dalvik-exchange, zipalign, apksigner, android.jar (Ubuntu packages)
set -e
cd "$(dirname "$0")"
: "${KEYSTORE:?path to your keystore}" "${KEYSTORE_PASS:?keystore password}"
export KEYSTORE_PASS
J=${ANDROID_JAR:-/usr/lib/android-sdk/platforms/android-23/android.jar}
rm -rf out && mkdir -p out/cls out/assets out/res/mipmap-xxxhdpi
cp ../index.html out/assets/
cp ../icon-192.png out/res/mipmap-xxxhdpi/ic_launcher.png
javac --release 8 -cp "$J" -d out/cls MainActivity.java
dalvik-exchange --dex --output=out/classes.dex out/cls
aapt package -f -M AndroidManifest.xml -S out/res -A out/assets -I "$J" -F out/u.apk
(cd out && aapt add u.apk classes.dex)
zipalign -f 4 out/u.apk out/a.apk
apksigner sign --ks "$KEYSTORE" --ks-pass env:KEYSTORE_PASS --key-pass env:KEYSTORE_PASS --out out/WarungMadura.apk out/a.apk
