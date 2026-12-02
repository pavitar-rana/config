#!/bin/bash
# Wi-Fi toggle: click to turn Wi-Fi on/off; icon reflects current state.

DEVICE=$(networksetup -listallhardwareports | awk '/Wi-Fi/{getline; print $2}')
ICON_ON="󰖩"   # nf-md-wifi
ICON_OFF="󰖪"  # nf-md-wifi_off

is_on() {
  networksetup -getairportpower "$DEVICE" | grep -q ": On"
}

if [ "$SENDER" = "mouse.clicked" ]; then
  if is_on; then
    networksetup -setairportpower "$DEVICE" off
  else
    networksetup -setairportpower "$DEVICE" on
  fi
fi

if is_on; then
  sketchybar --set "$NAME" icon="$ICON_ON" icon.color=0xffffffff
else
  sketchybar --set "$NAME" icon="$ICON_OFF" icon.color=0xff808080
fi
