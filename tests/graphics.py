#!/usr/bin/python3
"""Compare real X11 pixels from stock Tilix and the installed desktop launcher."""

import ast
import base64
import os
import re
import shlex
import subprocess
import sys
import tempfile
import time
from pathlib import Path

from PIL import ImageGrab


APP_ID = "com.gexperts.Tilix.ImagePreview"
COLORS = [(239, 40, 149), (28, 222, 90), (54, 117, 240), (252, 181, 27)]
WIDTH, HEIGHT = 64, 48


def wait_for(check, description, seconds=15):
    deadline = time.monotonic() + seconds
    while time.monotonic() < deadline:
        if check():
            return
        time.sleep(0.08)
    raise RuntimeError(f"Timed out waiting for {description}")


def send(control, payload=b""):
    sys.stdout.buffer.write(b"\033_G" + control.encode() + b";" + payload + b"\033\\")


def emit(directory):
    pixels = bytes(channel for y in range(HEIGHT) for x in range(WIDTH)
                   for channel in (*COLORS[(x + 2 * y) % 4], 255))
    encoded = base64.b64encode(pixels)
    sys.stdout.buffer.write(b"\033[?1049h\033[?25l\033[2J\033[4;7H")
    for offset in range(0, len(encoded), 4096):
        header = "a=t,t=d,f=32,s=64,v=48,i=71," if offset == 0 else ""
        more = int(offset + 4096 < len(encoded))
        send(f"{header}m={more},q=2", encoded[offset:offset + 4096])
    send("a=p,i=71,p=3,C=1,q=2")
    sys.stdout.buffer.flush()
    (directory / "shown").touch()
    wait_for((directory / "clear").exists, "clear signal", 40)
    send("a=d,d=I,i=71,q=2")
    sys.stdout.buffer.flush()
    (directory / "cleared").touch()
    wait_for((directory / "exit").exists, "exit signal", 40)
    sys.stdout.buffer.write(b"\033[?1049l\033[?25h")


def color_counts():
    screen = ImageGrab.grab(xdisplay=os.environ["DISPLAY"]).convert("RGB")
    counts = {color: count for count, color in screen.getcolors(screen.width * screen.height)}
    return [counts.get(color, 0) for color in COLORS]


def check_window_identity():
    tree = subprocess.check_output(["xwininfo", "-root", "-tree"], text=True)
    for xid in re.findall(r"^\s*(0x[0-9a-f]+) ", tree, re.MULTILINE):
        properties = subprocess.check_output(
            ["xprop", "-id", xid, "WM_CLASS", "_GTK_APPLICATION_ID"], text=True)
        if (f'WM_CLASS(STRING) = "{APP_ID}", "{APP_ID}"' in properties
                and f'= "{APP_ID}"' in properties.splitlines()[-1]):
            return True
    return False


def check_terminal(directory, preview):
    command = [sys.executable, str(Path(__file__).resolve()), "--emit", str(directory)]
    if preview:
        # Leave Exec untouched so this exercises the launcher used by the Dock.
        profile = ast.literal_eval(subprocess.check_output(
            ["gsettings", "get", "com.gexperts.Tilix.ProfilesList", "default"], text=True))
        schema = f"com.gexperts.Tilix.Profile:/com/gexperts/Tilix/profiles/{profile}/"
        subprocess.run(["gsettings", "set", schema, "custom-command", shlex.join(command)], check=True)
        subprocess.run(["gsettings", "set", schema, "use-custom-command", "true"], check=True)
        subprocess.run(["gio", "launch", f"/usr/share/applications/{APP_ID}.desktop"], check=True)
    else:
        stock = subprocess.Popen(["/usr/bin/tilix", "--new-process", "-e", *command])

    try:
        wait_for((directory / "shown").exists, "a running fixture")
        if preview:
            wait_for(check_window_identity, "the preview's X11 class and GTK application ID")
        expected = [WIDTH * HEIGHT // len(COLORS)] * len(COLORS) if preview else [0] * len(COLORS)
        # Allow the stock window its first frame before sampling a negative control.
        time.sleep(0.3)
        wait_for(lambda: color_counts() == expected, f"visible color counts {expected}")
        (directory / "clear").touch()
        wait_for((directory / "cleared").exists, "image deletion")
        wait_for(lambda: color_counts() == [0] * len(COLORS), "all fixture pixels to clear")
        print(f"{'Dock launcher' if preview else 'Stock Tilix'}: {expected}, cleared to zero", flush=True)
    finally:
        (directory / "clear").touch()
        (directory / "exit").touch()
        if not preview:
            stock.wait(timeout=10)


if __name__ == "__main__":
    if sys.argv[1:2] == ["--emit"]:
        emit(Path(sys.argv[2]))
    else:
        if os.environ.get("GSETTINGS_BACKEND") != "keyfile" or not Path("/.dockerenv").exists():
            sys.exit("Run through tests/check-package in the disposable build container.")
        for preview in (False, True):
            with tempfile.TemporaryDirectory() as directory:
                check_terminal(Path(directory), preview)
