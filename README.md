# Horizons

Vova Zakharov · Ghosts of Flesh · 2:48

[Hybrid release](https://github.com/vovas-music/horizons/releases/tag/studio-hybrid-v1)
·
[Full mix](https://github.com/vovas-music/horizons/releases/download/studio-hybrid-v1/Horizons-Detail.mp3)
·
[Instrumental](https://github.com/vovas-music/horizons/releases/download/studio-hybrid-v1/Horizons-Detail-Instrumental.mp3)
·
[REAPER package](https://github.com/vovas-music/horizons/releases/download/studio-hybrid-v1/Horizons-Hybrid.zip)

The original session and album masters are at the root of this repository.
[Studio](Studio/) holds the new instrumental performance, editable projects and
score. The guide vocal was separated from the album.

## Open the session from a checkout

Close REAPER. From this directory use Python 3.10 or later.

```sh
python3 Studio/setup.py
```

On Windows run `py -3 Studio/setup.py`. Rescan the printed VST3 path under
**Preferences → Plug-ins → VST**. Open **Studio/Hybrid.RPP** for the revised
mix. Switch any part to its MIDI instrument or route a live guitar through the
same amp. For MIDI only use **Live.RPP** with `--live-only`. For playback
without plug-ins use **Detail.RPP** with `--media-only`.

[Setup and recording guide](Studio/README.md) · [Session source](Studio/Source/)
·
[Instrument and effect code](https://github.com/vzakharov/vovazakharov.com/tree/57db0c5f8c017084a0457fb4c289d4ea34205369/studio/plugins)
·
[Blank studio kit](https://github.com/vovas-music/horizons/releases/download/studio-hybrid-v1/Studio-Starter.zip)

## Earlier band sessions

| Project                                 | Performance                                                    |
| --------------------------------------- | -------------------------------------------------------------- |
| [Balanced.RPP](Studio/Balanced.RPP)     | Wide lead, linked rhythm compression and revised track EQ      |
| [Horizons.RPP](Studio/Horizons.RPP)     | First kit and picked lead                                      |
| [Alternate.RPP](Studio/Alternate.RPP)   | Second kit and wide lead with pull-offs at 2:08                |
| [Tight kit.RPP](Studio/Tight%20kit.RPP) | Shorter kick contact, fewer hat strokes and the same wide lead |

The
[Band release](https://github.com/vovas-music/horizons/releases/tag/studio-band-v1)
preserves all four earlier projects and masters.

## Play the parts

[Drum chart with kit key](Studio/Parts/Horizons-Drums.pdf) ·
[Drum MusicXML](Studio/Parts/Horizons-Drums.musicxml) ·
[Drum MIDI](Studio/Parts/Horizons-Drums.mid)

[Guitar TAB in E](Studio/Parts/Horizons-TAB-E.pdf) ·
[Guitar TAB in C♯](Studio/Parts/Horizons-TAB-Cs.pdf) ·
[Bass TAB](Studio/Parts/Horizons-TAB-Bass.pdf) ·
[Staff notation](Studio/Parts/Horizons-Notation.pdf) ·
[Ensemble score](Studio/Parts/Ensemble/Horizons-Score.pdf)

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
