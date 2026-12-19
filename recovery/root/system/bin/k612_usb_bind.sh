#!/system/bin/sh
while true; do
    if [ -e /sys/class/udc/a600000.dwc3 ]; then
        CFG=$(getprop sys.usb.config)
        UDC=$(cat /config/usb_gadget/g1/UDC 2>/dev/null)
        if [ -z "$UDC" ] && [ -n "$CFG" ] && [ "$CFG" != "none" ] && [ -e /config/usb_gadget/g1/configs/b.1/f1 ]; then
            echo a600000.dwc3 > /config/usb_gadget/g1/UDC 2>/dev/null
        fi
    fi
    sleep 2
done
