#!/system/bin/sh
# Do NOT assume where your module will be located.
# ALWAYS use $MODDIR if you need to know where this script
# and module is placed.
# This will make sure your module will still work
# if Magisk change its mount point in the future
MODDIR=${0%/*}

# This script will be executed in late_start service mode

# sleep 3
# setprop sys.usb.config win,hid,adb

# TODO: remove
# sleep 3
# mkdir -p /config/usb_gadget/g1/functions/hid.0
# mkdir -p /config/usb_gadget/g1/functions/hid.1

# mkdir -p /config/usb_gadget/g1/functions/acm.usb0
# mkdir -p /config/usb_gadget/g1/functions/ecm.usb0
# mkdir -p /config/usb_gadget/g1/functions/hid.0
# echo "1" > /config/usb_gadget/g1/functions/hid.0/protocol
# echo "1" > /config/usb_gadget/g1/functions/hid.0/subclass
# echo "8" > /config/usb_gadget/g1/functions/hid.0/report_length
# cp /system/etc/keyboard-descriptor.bin /config/usb_gadget/g1/functions/hid.0/report_desc
# mkdir -p /config/usb_gadget/g1/functions/hid.1
# echo "1" > /config/usb_gadget/g1/functions/hid.1/protocol
# echo "2" > /config/usb_gadget/g1/functions/hid.1/subclass
# echo "4" > /config/usb_gadget/g1/functions/hid.1/report_length
# cp /system/etc/mouse-descriptor.bin /config/usb_gadget/g1/functions/hid.1/report_desc
