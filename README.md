# Horizons

Vova Zakharov · Ghosts of Flesh · 2:48

[Studio release](https://github.com/vovas-music/horizons/releases/tag/studio-band-v1)
·
[Play the full mix](https://github.com/vovas-music/horizons/releases/download/studio-band-v1/Horizons-Balanced.mp3)
·
[Instrumental](https://github.com/vovas-music/horizons/releases/download/studio-band-v1/Horizons-Balanced-Instrumental.mp3)

The original session and album masters are at the root of this repository. The
[Studio edition](Studio/) has a new instrumental performance and a guide vocal
separated from the album. The guide contains harmonies, effects and a little
instrumental bleed.

## Play or record

Download
[the REAPER package](https://github.com/vovas-music/horizons/releases/download/studio-band-v1/Horizons-Band.zip)
and extract the entire folder. Start with **Balanced.RPP** for the revised
guitar dynamics, wide pull-off lead and second kit. Mute **Guide vocal** to hear
the band or record on **New vocal**. Playback uses the unmastered tracks at 44.1
kHz. No plug-ins are required.

| Project                                 | Performance                                                    |
| --------------------------------------- | -------------------------------------------------------------- |
| [Balanced.RPP](Studio/Balanced.RPP)     | Wide lead, linked rhythm compression and revised track EQ      |
| [Horizons.RPP](Studio/Horizons.RPP)     | First kit and picked lead                                      |
| [Alternate.RPP](Studio/Alternate.RPP)   | Second kit and wide lead with pull-offs at 2:08                |
| [Tight kit.RPP](Studio/Tight%20kit.RPP) | Shorter kick contact, fewer hat strokes and the same wide lead |

The four projects share the [14-track MIDI](Studio/Horizons.mid). Expand the
folders to find the muted note lanes and eight direct recordings. The stereo
prints carry the performance details. MIDI edits require a fresh render. Use the
[Studio source](https://github.com/vzakharov/vovazakharov.com/tree/d4e506a8c4c3a840c444919652bd1a85fc15bc74/studio)
for instruments, reamping and mastering.

To recreate the listening master, render the whole Balanced project from zero at
unity gain to a fresh stereo `Tracking.wav` at 44.1 kHz without normalization.
In the source tree's `studio` folder, install the Python requirements and run

```sh
python -m offline.rebalance ../Tracking.wav --master ../Balanced.wav
```

The
[mix guide](https://github.com/vzakharov/vovazakharov.com/blob/d4e506a8c4c3a840c444919652bd1a85fc15bc74/studio/offline/README.md#balanced-mix)
covers replacement guitar takes and the print routing.

For a checkout, put the archive's `Media`, `Alternates` and `Balanced`
directories inside `Studio` beside the projects. Run `sha256sum -c media.sha256`
there to check the recordings. All project paths are relative.

## Play the parts

[Guitar TAB in E](Studio/Parts/Horizons-TAB-E.pdf) ·
[Guitar TAB in C♯](Studio/Parts/Horizons-TAB-Cs.pdf) ·
[Bass TAB](Studio/Parts/Horizons-TAB-Bass.pdf) ·
[Staff notation](Studio/Parts/Horizons-Notation.pdf)

Both guitar books sound in A minor without a capo. The bass uses five-string
drop A for the low A0. The [editable parts](Studio/Parts/) include MusicXML and
LilyPond sources. The part numbers and page ranges are in the
[player guide](Studio/Parts/Read%20me.txt).

## Compare

Download
[the A/B/C listening desk](https://github.com/vovas-music/horizons/releases/download/studio-band-v1/Horizons-ABC.html)
and open the saved HTML in a browser. A and B compare the **same earlier**
performance through the 2.6.1 and 2.7 masters. C is Alternate.RPP through the
2.6.1 chain. All three include the same guide vocal. Press A, B or C to switch
mid-phrase. The
[solo player](https://github.com/vovas-music/horizons/releases/download/studio-band-v1/Horizons-Solo.html)
isolates the instruments and compares all three drum performances.

To compare the two mixes of the wide lead, use
[Alternate](https://github.com/vovas-music/horizons/releases/download/studio-band-v1/Horizons-Full.mp3)
and
[Balanced](https://github.com/vovas-music/horizons/releases/download/studio-band-v1/Horizons-Balanced.mp3).
They share the same timing and vocal.
