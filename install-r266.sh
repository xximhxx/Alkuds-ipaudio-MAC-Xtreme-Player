#!/bin/sh
set -eu
HERE=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
export ALKUDS_DEPS_FOREGROUND=1
opkg install --force-reinstall "$HERE/Alkuds_ipaudio-r266.ipk"
python3 /usr/lib/enigma2/python/Plugins/Extensions/Alkuds/ipaudioinstall.py
echo "Alkuds R266 installed. Restarting Enigma2..."
if command -v systemctl >/dev/null 2>&1 && systemctl restart enigma2; then
    :
else
    init 4
    sleep 2
    init 3
fi
