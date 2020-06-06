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

section_begin='### HID GADGET BEGIN'
section_end='### HID GADGET END'

mount -o rw,remount / || mount -o rw,remount /system

rm -rf /hid-gadget

ui_print 'Restore init.usb.configfs.rc'
remove_section /init.usb.configfs.rc "${section_begin}" "${section_end}"

ui_print 'Restore ueventd.rc'
remove_section /ueventd.rc "${section_begin}" "${section_end}"

mount -o ro,remount / || mount -o ro,remount /system

/vendor/ueventd.rc
