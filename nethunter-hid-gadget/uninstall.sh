# remove_section <file> <begin search string> <end search string>
remove_section() {
  local begin endstr last end;
  begin=$(grep -n "$2" $1 | head -n1 | cut -d: -f1);
  if [ "$begin" ]; then
    if [ "$3" == " " -o ! "$3" ]; then
      endstr='^[[:space:]]*$';
      last=$(wc -l $1 | cut -d\  -f1);
    else
      endstr="$3";
    fi;
    for end in $(grep -n "$endstr" $1 | cut -d: -f1) $last; do
      if [ "$end" ] && [ "$begin" -lt "$end" ]; then
        sed -i "${begin},${end}d" $1;
        break;
      fi;
    done;
  fi;
}

hardware=$(getprop ro.hardware)
section_begin='### HID GADGET BEGIN'
section_end='### HID GADGET END'
targetfile=

mount -o rw,remount /vendor || mount -o rw,remount /system

ui_print "- Remove keyboard-descriptor.bin and mouse-descriptor.bin"
rm -rf /vendor/keyboard-descriptor.bin
rm -rf /vendor/mouse-descriptor.bin

targetfile="/vendor/etc/init/init.nethunter.rc"
ui_print "- Remove ${targetfile}"
rm "${targetfile}"

targetfile="/vendor/etc/init/init.nethunter-android-composite.rc"
ui_print "- Remove ${targetfile}"
rm "${targetfile}"

targetfile="/vendor/ueventd.rc"
ui_print "- Restore ${targetfile}"
remove_section "${targetfile}" "${section_begin}" "${section_end}"

mount -o ro,remount /vendor || mount -o ro,remount /system
