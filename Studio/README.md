# Horizons in REAPER

## Quick start

If you extracted
[Horizons-Hybrid.zip](https://github.com/vovas-music/horizons/releases/download/studio-hybrid-v1/Horizons-Hybrid.zip),
open **Detail.RPP** immediately for playback. The archive includes the audio. To
edit instruments, run `python3 setup.py --live-only` from the extracted folder
and rescan in REAPER. On Windows use `py -3` in place of `python3`.

For a Git checkout, close REAPER and run the following from the repository root
with Python 3.10 or later. No Python packages or developer tools are needed.

```sh
python3 Studio/setup.py
```

On Windows use `py -3 Studio/setup.py`. In REAPER, check **Preferences →
Plug-ins → VST** for the printed directory, add it if necessary and rescan. Open
**Studio/Hybrid.RPP**. The first play uses the revised stereo prints and guide
vocal. The instrument tracks are already loaded and muted by folder. Save a
working copy alongside the original before recording or editing.

| Project                  | Source                                                            | Requirements           |
| ------------------------ | ----------------------------------------------------------------- | ---------------------- |
| [Hybrid.RPP](Hybrid.RPP) | Revised mix, switchable per part to MIDI, dry recordings or input | Audio and Studio VST3s |
| [Live.RPP](Live.RPP)     | All 14 MIDI parts, raw instruments and separate effects           | VST3s only             |
| [Detail.RPP](Detail.RPP) | Revised mix with no active plug-ins                               | Audio only             |

The live models and the more elaborate offline renders sound different. The
separate [MIDI file](Horizons.mid) is for interchange. Both editable projects
already contain it. The guide was separated from the album and includes
harmonies, effects and a little bleed. Mute **Guide vocal** for the
instrumental, or arm **New vocal**. The guide fader rides lift the quieter
chorus entrances. The revised clean print brings up sustain during the first
riff. The projects play at tracking level, before mastering.

## Change one part

1. Expand a part, for example **Rhythm**. Mute **Rhythm / Print** and unmute
   **Rhythm / HzIron**. Change notes on the **MIDI** child. The instrument feeds
   the amp on the folder. The print bypasses that amp.
2. To use the prepared direct recording, mute **MIDI** and unmute **Dry take**.
   To record yourself, mute both of those children. Unmute **Live DI**, select a
   mono instrument input and arm just that lane. Match the input gain and adjust
   the same amp, cabinet or room. The other rhythm guitar is an independent
   take.
3. For quick switching, use **Actions → Show action list → New action → Load
   ReaScript** and select [switch.lua](switch.lua). Select one or more part
   folders or their children and run it. The first selected part's print
   determines the new mode for the selection. This only toggles the two sibling
   mutes. It leaves the MIDI, dry and live input choices alone.

For a new song,
[Studio-Starter.zip](https://github.com/vovas-music/horizons/releases/download/studio-hybrid-v1/Studio-Starter.zip)
has an empty session, eleven track templates, eleven effect chains and the same
12 plug-ins. Install only one copy of each plug-in.

## Player books

[Drum kit](Parts/Horizons-Drums.pdf) · [Drum MIDI](Parts/Horizons-Drums.mid) ·
[Guitar and bass notation](Parts/Horizons-Notation.pdf) ·
[E standard TAB](Parts/Horizons-TAB-E.pdf) ·
[C♯ standard TAB](Parts/Horizons-TAB-Cs.pdf) ·
[Bass TAB](Parts/Horizons-TAB-Bass.pdf) ·
[Ensemble score](Parts/Ensemble/Horizons-Score.pdf)

## Installation details

[setup.py](setup.py) downloads only missing groups into a temporary directory.
It verifies the ZIPs and each selected file before copying. It skips identical
files and stops on conflicts. Opening a project never runs the installer. Use
`--check` to verify without downloading, `--live-only` for plug-ins,
`--media-only` for the printed sessions, or `--vst-dir PATH` for a custom
location. No administrator access is required for the defaults.

| Host                 | Bundle folder      | Default VST3 directory                |
| -------------------- | ------------------ | ------------------------------------- |
| Apple Silicon        | aarch64-macos      | `~/Library/Audio/Plug-Ins/VST3`       |
| Intel Mac or Rosetta | x86_64-macos       | `~/Library/Audio/Plug-Ins/VST3`       |
| Windows x64          | x86_64-windows-gnu | `%LOCALAPPDATA%\Programs\Common\VST3` |
| Linux x86-64         | x86_64-linux       | `~/.vst3`                             |

Match REAPER's architecture. Use `--platform x86_64-macos` for Intel REAPER
under Rosetta. Linux x86-64 was tested in REAPER 7.86. Windows and macOS builds
have no publisher signature or Apple notarization and have not been tested on
native hosts. See the
[native build instructions](https://github.com/vzakharov/vovazakharov.com/tree/57db0c5f8c017084a0457fb4c289d4ea34205369/studio)
if the host blocks a binary.

For an offline install, use `--archives PATH` with these original ZIPs in one
folder. For a manual install, copy the following contents.

- [Horizons-Live.zip](https://github.com/vzakharov/vovazakharov.com/releases/download/horizons-studio-v2.7/Horizons-Live.zip)
  supplies `Studio/Plug-ins/<platform>/*.vst3`. Copy the intact bundles to your
  VST3 directory and rescan. Ignore the older project in that ZIP.
- [Horizons-Band.zip](https://github.com/vovas-music/horizons/releases/download/studio-band-v1/Horizons-Band.zip)
  supplies `Media`, `Balanced` and `Alternates`. Copy these folders next to the
  projects.
- [Horizons-Detail-REAPER.zip](https://github.com/vovas-music/horizons/releases/download/studio-hybrid-v1/Horizons-Detail-REAPER.zip)
  supplies the additional `Detail` folder. This is also the small upgrade for
  someone who already has the Band sessions.

## Rebuild the projects

[Source/song.json](Source/song.json) stores timing, routing, controls, media
paths and the guide envelope. [Source/notes](Source/notes) contains one file per
performance. Each line gives start and end in seconds, MIDI pitch and velocity.
The
[exporter](https://github.com/vzakharov/vovazakharov.com/blob/57db0c5f8c017084a0457fb4c289d4ea34205369/studio/hybrid.py)
writes **Hybrid.RPP**, **Live.RPP**, **Horizons.mid** and **switch.lua** from
these files. The rendered audio is a separate input. Changing notes changes live
playback. Changes saved in REAPER stay in that project and do not write back to
the JSON files.

From the repository root, with an active Python virtual environment, run

```sh
python3 -m pip install mido==1.3.3
python3 Studio/rebuild.py Studio/build
```

The script verifies the five source files pinned in [tools.json](tools.json)
before running them. For offline use add
`--studio /path/to/vovazakharov.com/studio` at the pinned revision. Choose a new
output directory each time. Open the live project there, or copy the generated
hybrid project beside the audio under a new name. The
[engraving commands](https://github.com/vzakharov/vovazakharov.com/tree/57db0c5f8c017084a0457fb4c289d4ea34205369/studio/songs/horizons#band-score-and-tablature-from-the-session)
use the very same Source folder.

For the listening master, render the whole Detail or default Hybrid project from
zero at unity gain, 44.1 kHz stereo for 168 seconds with no normalization. In
the pinned tool repository's `studio` directory, install its requirements and
run the following with the tracking WAV in the parent directory.

```sh
python -m offline.rebalance ../Tracking.wav --master ../Detail.wav
```
