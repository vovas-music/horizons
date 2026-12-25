"""Rebuild the two editable projects, MIDI and switch action in a new directory."""

import argparse
import hashlib
import json
import subprocess
import sys
import tempfile
import urllib.request
from importlib.metadata import PackageNotFoundError, version
from pathlib import Path

ROOT = Path(__file__).resolve().parent
LOCK = json.loads((ROOT / "tools.json").read_text(encoding="utf-8"))
BASE = "https://raw.githubusercontent.com/vzakharov/vovazakharov.com"


def stage(folder, local):
    for name, expected in LOCK["files"].items():
        if local:
            data = (local / name).read_bytes().replace(b"\r\n", b"\n")
        else:
            url = f"{BASE}/{LOCK['revision']}/studio/{name}"
            with urllib.request.urlopen(url, timeout=60) as source:
                data = source.read()
        if hashlib.sha256(data).hexdigest() != expected:
            sys.exit(
                f"Source mismatch for {name}. Expected revision {LOCK['revision']}."
            )
        file = folder / name
        file.parent.mkdir(parents=True, exist_ok=True)
        file.write_bytes(data)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "destination", type=Path, help="A fresh directory for the new files"
    )
    parser.add_argument(
        "--studio", type=Path, help="Use a local studio source directory offline"
    )
    args = parser.parse_args()
    if args.destination.exists():
        sys.exit("Choose a new directory to preserve previous projects.")
    try:
        version("mido")
    except PackageNotFoundError:
        sys.exit("Install Mido first with python -m pip install mido==1.3.3")
    with tempfile.TemporaryDirectory() as work:
        folder = Path(work)
        stage(folder, args.studio)
        subprocess.run(
            [sys.executable, folder / "hybrid.py", ROOT / "Source", args.destination],
            check=True,
        )
    for name in ("Hybrid.RPP", "Live.RPP", "Horizons.mid", "switch.lua"):
        same = (args.destination / name).read_bytes() == (ROOT / name).read_bytes()
        print(name, "matches checkout" if same else "changed")
    print("Keep Hybrid.RPP beside the session media when opening the new version.")


if __name__ == "__main__":
    try:
        main()
    except OSError as exc:
        sys.exit(f"Rebuild stopped. {exc}")
