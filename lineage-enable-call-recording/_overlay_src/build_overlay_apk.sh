#!/usr/bin/env bash

target_apk=../system/vendor/overlay/lineage-dialer-overlay-enable-call-recoring.apk

echo "Generate unsigned and unaligned APK"
aapt2 compile -v --dir res/ -o overlay.flata
aapt2 link -v --no-resource-removal \
      -I ~/.android/sdk/platforms/android-35/android.jar \
      --manifest AndroidManifest.xml \
      --min-sdk-version 23 \
      --target-sdk-version 29 \
      -o "${target_apk}" overlay.flata

echo "Sign the APK with debug.keystore"
apksigner sign --ks ~/.android/debug.keystore --ks-pass "pass:android" --ks-key-alias androiddebugkey "${target_apk}"

echo "Cleanup"
rm -f overlay.flata "${target_apk}".idsig

echo "Done, output: ${target_apk}"
