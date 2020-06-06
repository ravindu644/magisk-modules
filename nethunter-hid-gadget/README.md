# Enable Nethunter HID gadget function

## How to use it
After successful installation of this magisk module, execute `setprop
sys.usb.config win,hid,adb`, and there should be `/dev/hidgX` devices,
then connect usb to PC and apps that support gadget will work, such as
[USB Keyboard](https://github.com/pelya/android-keyboard-gadget).
