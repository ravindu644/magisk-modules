# Enable Nethunter HID gadget function

## How to use it
After successful installation of this magisk module, execute `setprop
sys.usb.config win,hid,adb`, and there should be `/dev/hidgX` devices,
then connect usb to PC and apps that support gadget will work, such as
[USB Keyboard](https://github.com/pelya/android-keyboard-gadget).

## Q&A

- Not working and dmesg shows 'mkdir() failed: Function not implemented'

  Your kernel don't support hid function for configfs, set
  `CONFIG_USB_CONFIGFS_F_HID=y` and recomnpile the kernel.
