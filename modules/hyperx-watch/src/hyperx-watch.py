#!/usr/bin/env python3
#-------------------------------------------------------------------------------
# Restart the HyperX Cloud III Wireless audio stream when the headset connects.
#
# The dongle stays enumerated while the headset is off. A stream that starts in
# that state stays silent after the headset connects, until it restarts. The
# dongle's HID interface reports each connect, which triggers the restart.
#-------------------------------------------------------------------------------

import glob
import subprocess
import sys
import time

HIDRAW_GLOB = "/dev/input/by-id/usb-HP__Inc_HyperX_Cloud_III_Wireless_*-if03-hidraw"
SINK_PREFIX = "alsa_output.usb-HP__Inc_HyperX_Cloud_III_Wireless_"
CONNECTED = bytes([0x66, 0x0B, 0x01])


def find_hidraw():
    paths = glob.glob(HIDRAW_GLOB)
    return paths[0] if paths else None


def find_sink():
    sinks = subprocess.run(
        ["pactl", "list", "short", "sinks"], capture_output=True, text=True
    ).stdout
    for line in sinks.splitlines():
        name = line.split("\t")[1]
        if name.startswith(SINK_PREFIX):
            return name
    return None


def restart_stream():
    sink = find_sink()
    if sink is None:
        return
    subprocess.run(["pactl", "suspend-sink", sink, "1"])
    subprocess.run(["pactl", "suspend-sink", sink, "0"])
    print(f"Headset connected, restarted {sink}.", flush=True)


def main():
    path = find_hidraw()
    if path is None:
        sys.exit("HyperX Cloud III Wireless dongle not found.")
    with open(path, "rb", buffering=0) as hidraw:
        print(f"Watching {path}.", flush=True)
        while report := hidraw.read(64):
            if report.startswith(CONNECTED):
                restart_stream()


if __name__ == "__main__":
    try:
        main()
    except OSError as error:
        # The dongle was unplugged or re-enumerated; systemd restarts the watch.
        time.sleep(1)
        sys.exit(f"Lost the dongle: {error}")
