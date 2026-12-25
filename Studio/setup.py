"""Install the Horizons session media and user-level Studio VST3s. Python 3.10+."""

import argparse
import hashlib
import json
import os
import platform
import shutil
import sys
import tempfile
import urllib.request
import zipfile
from pathlib import Path, PurePosixPath

ROOT = Path(__file__).resolve().parent
BUNDLES = json.loads((ROOT / "bundles.json").read_text(encoding="utf-8"))
SONG = "vovas-music/horizons"
TOOLS = "vzakharov/vovazakharov.com"
LIVE = "Horizons-Live.zip"
BAND = "Horizons-Band.zip"
DETAIL = "Horizons-Detail-REAPER.zip"
ARCHIVES = {
    LIVE: (
        TOOLS,
        "horizons-studio-v2.7",
        "db4e51ca744147fb7c92100cefc5cc5adceebf7dd1e46bbbe97345cf3e3757c9",
    ),
    BAND: (
        SONG,
        "studio-band-v1",
        "f21d21330f43405c239a2e61449281f8602f688c491675cb195780e69c498cdc",
    ),
    DETAIL: (
        SONG,
        "studio-hybrid-v1",
        "72c9d71c83173e908089142e4a21c5349b07b9d20fdec4caf870d71f5de6388d",
    ),
}
EXTRA = {
    "Detail/Arpeggio.flac": "c316f6d26e1e5bd8794bd04a77b5732031e0a660f8d5242e7098e7a089d40bbd"
}


def native():
    cpu = platform.machine().lower()
    cpu = {"arm64": "aarch64", "amd64": "x86_64"}.get(cpu, cpu)
    system = {"win32": "windows-gnu", "darwin": "macos"}.get(sys.platform, sys.platform)
    return cpu + "-" + system


def vst_directory():
    if sys.platform == "win32":
        return Path(os.environ["LOCALAPPDATA"]) / "Programs/Common/VST3"
    if sys.platform == "darwin":
        return Path.home() / "Library/Audio/Plug-Ins/VST3"
    return Path.home() / ".vst3"


def digest(path):
    h = hashlib.sha256()
    with path.open("rb") as f:
        for chunk in iter(lambda: f.read(1024 * 1024), b""):
            h.update(chunk)
    return h.hexdigest()


def archive(name, local, temp):
    repo, tag, expected = ARCHIVES[name]
    if local:
        path = local / name
    else:
        path = temp / name
        url = f"https://github.com/{repo}/releases/download/{tag}/{name}"
        print(f"Downloading {url}", flush=True)
        with urllib.request.urlopen(url, timeout=90) as src, path.open("xb") as dst:
            shutil.copyfileobj(src, dst)
    if digest(path) != expected:
        raise ValueError(f"Unexpected archive checksum for {name}")
    return zipfile.ZipFile(path)


def safe(root, rel):
    parts = PurePosixPath(rel).parts
    if not parts or rel.startswith("/") or ".." in parts or "\\" in rel or ":" in rel:
        raise ValueError(f"Unsafe manifest entry {rel!r}")
    path = root
    for part in parts:
        path = path / part
        if path.is_symlink() or not path.resolve().is_relative_to(root.resolve()):
            raise ValueError(f"Refusing redirected target {path}")
    return path


def missing(root, files):
    wanted = {}
    for rel, expected in files.items():
        path = safe(root, rel)
        if not path.exists():
            wanted[rel] = expected
        elif not path.is_file() or digest(path) != expected:
            raise ValueError(
                f"Existing file differs. Move it aside to continue. File is {path}"
            )
    return wanted


def plan(args):
    groups = []
    if not args.media_only:
        if args.platform not in BUNDLES:
            raise ValueError(
                f"No native build for {args.platform}. Use --media-only for Detail.RPP."
            )
        root = (args.vst_dir or vst_directory()).expanduser()
        files = BUNDLES[args.platform]
        wanted = missing(root, files)
        for rel in wanted:
            folder = root / rel.split("/")[0]
            if folder.exists():
                raise ValueError(
                    f"Move the incomplete or different bundle aside first. Folder is {folder}"
                )
        groups.append((LIVE, root, f"Studio/Plug-ins/{args.platform}/", wanted))
    if not args.live_only:
        lines = (ROOT / "media.sha256").read_text(encoding="utf-8").splitlines()
        media = {line[66:]: line[:64] for line in lines if line}
        groups.append((BAND, ROOT, "Horizons/", missing(ROOT, media)))
        groups.append((DETAIL, ROOT, "", missing(ROOT, EXTRA)))
    return groups


def install(groups, local):
    with tempfile.TemporaryDirectory() as work:
        jobs = []
        # Validate all selected archives and individual files before installing.
        for name, root, prefix, wanted in groups:
            if not wanted:
                continue
            with archive(name, local, Path(work)) as z:
                for rel, expected in wanted.items():
                    path = safe(Path(work) / (name + ".files"), rel)
                    path.parent.mkdir(parents=True, exist_ok=True)
                    with z.open(prefix + rel) as source, path.open("xb") as dst:
                        shutil.copyfileobj(source, dst)
                    if digest(path) != expected:
                        raise ValueError(f"Checksum mismatch for {rel}")
                    jobs.append((root, rel, path))
        for root, rel, path in jobs:
            target = safe(root, rel)
            target.parent.mkdir(parents=True, exist_ok=True)
            with path.open("rb") as source, target.open("xb") as dst:
                shutil.copyfileobj(source, dst)
            if "/MacOS/" in rel or rel.endswith(".so"):
                target.chmod(0o755)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument(
        "--live-only", action="store_true", help="Only the 12 VST3 bundles"
    )
    mode.add_argument(
        "--media-only", action="store_true", help="Only audio for the print projects"
    )
    parser.add_argument(
        "--check", action="store_true", help="Verify existing files without downloads"
    )
    parser.add_argument("--vst-dir", type=Path, help="Override the user VST3 directory")
    parser.add_argument("--platform", choices=sorted(BUNDLES), default=native())
    parser.add_argument(
        "--archives", type=Path, help="Offline folder with the original ZIPs"
    )
    args = parser.parse_args()
    groups = plan(args)
    if not args.check:
        install(groups, args.archives)
        groups = plan(args)
    for name, root, _, wanted in groups:
        if wanted:
            raise ValueError(f"Missing {len(wanted)} files from {name} under {root}")
        print(f"Verified {name} files under {root}")
    if not args.media_only:
        print(
            "Include the VST3 directory in REAPER Preferences > Plug-ins > VST and rescan."
        )
    print(
        "Open",
        ROOT
        / (
            "Live.RPP"
            if args.live_only
            else "Detail.RPP"
            if args.media_only
            else "Hybrid.RPP"
        ),
    )


if __name__ == "__main__":
    try:
        main()
    except (OSError, KeyError, ValueError, zipfile.BadZipFile) as exc:
        sys.exit(f"Setup stopped. {exc}")
