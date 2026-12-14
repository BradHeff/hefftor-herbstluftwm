#!/bin/bash
# Toggle the picom compositor (compton was renamed to picom)
if pgrep -x "picom" > /dev/null
then
	killall picom
elif systemd-detect-virt --vm --quiet; then
	# Same as autostart: xrender without damage tracking in VMs
	picom -b --config ~/.config/herbstluftwm/picom.conf --backend xrender --no-use-damage
else
	picom -b --config ~/.config/herbstluftwm/picom.conf
fi
