#!/bin/bash
# Turns a Raspberry Pi 4 into a Watchdesk television: it starts, opens the console full screen, and nothing else.
# This is the version with Chromium, so the YouTube cameras work. It runs on Raspberry Pi OS Lite, 64-bit.
#   Run it on the Pi as your normal user:   bash pi-kiosk.sh          (HDMI)
#                                           bash pi-kiosk.sh crt      (the yellow composite plug, NTSC)
#   To undo:                                bash pi-kiosk.sh remove
set -e
URL='https://samueledmondson.github.io/watchdesk/#tv'
CFG=/boot/firmware/config.txt; CMD=/boot/firmware/cmdline.txt; START="$HOME/.watchdesk"
[ "$(id -u)" = 0 ] && { echo "Run this as your normal user, not with sudo."; exit 1; }
if [ "$1" = remove ]; then
  rm -f "$START"; sed -i '/# watchdesk$/d' "$HOME/.bash_profile"
  [ -f $CFG.before-watchdesk ] && sudo cp $CFG.before-watchdesk $CFG
  [ -f $CMD.before-watchdesk ] && sudo cp $CMD.before-watchdesk $CMD
  sudo raspi-config nonint do_boot_behaviour B1; echo "Removed. Restart to finish."; exit
fi
sudo apt-get update
CHROME=chromium; apt-cache show chromium >/dev/null 2>&1 || CHROME=chromium-browser
sudo apt-get install -y --no-install-recommends cage "$CHROME" fonts-dejavu-core
cat > "$START" <<EOF
#!/bin/bash
# Starts again by itself if Chromium ever stops.
while :; do
  cage -- $CHROME --kiosk --no-first-run --noerrdialogs --disable-infobars --disable-session-crashed-bubble --autoplay-policy=no-user-gesture-required '$URL'
  sleep 3
done
EOF
chmod +x "$START"
touch "$HOME/.bash_profile"
grep -q '# watchdesk$' "$HOME/.bash_profile" || echo '[ "$(tty)" = /dev/tty1 ] && exec "$HOME/.watchdesk" # watchdesk' >> "$HOME/.bash_profile"
sudo raspi-config nonint do_boot_behaviour B2   # log in by itself on the TV
if [ "$1" = crt ]; then
  [ -f $CFG.before-watchdesk ] || sudo cp $CFG $CFG.before-watchdesk
  [ -f $CMD.before-watchdesk ] || sudo cp $CMD $CMD.before-watchdesk
  sudo sed -i 's/^dtoverlay=vc4-kms-v3d.*/dtoverlay=vc4-kms-v3d,composite/' $CFG
  grep -q 'Composite-1' $CMD || sudo sed -i '1s/$/ video=Composite-1:720x480@60ie/' $CMD
fi
echo "Done. Restart with: sudo reboot"
