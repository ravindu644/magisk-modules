mount -o rw,remount /system || mount -o rw,remount /

targetfile="/etc/init/android.hardware.light@2.0-service.judyln.rc"
ui_print "- Remove ${targetfile}"
rm "${targetfile}"

targetfile="/system/bin/hw/android.hardware.light@2.0-service.judyln"
ui_print "- Remove ${targetfile}"
rm "${targetfile}"
rmdir /system/bin/hw || true

mount -o ro,remount /system || mount -o ro,remount /
