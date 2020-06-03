
# remove_line <file> <line match string>
remove_line() {
  if grep -q "$2" $1; then
    local line=$(grep -n "$2" $1 | head -n1 | cut -d: -f1);
    sed -i "${line}d" $1;
  fi;
}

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

# Patch ueventd.rc
mount -o rw,remount / || mount -o rw,remount /system
# replace_line /ueventd.rc "# HID driver\n/dev/hidg\* 0666 root root"
# remove_section /ueventd.rc '### HID BEGIN' '### HID END'
remove_line /ueventd.rc "# HID driver"
remove_line /ueventd.rc "/dev/hidg\* 0666 root root"
mount -o ro,remount / || mount -o ro,remount /system

/vendor/ueventd.rc
