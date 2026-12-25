\version "2.24.4"
#(set-global-staff-size 18)
#(set-default-paper-size "a4")
ink = #(rgb-color 0.06 0.19 0.24)
sea = #(rgb-color 0.04 0.40 0.40)
\paper {
  left-margin = 17\mm
  right-margin = 15\mm
  top-margin = 16\mm
  bottom-margin = 17\mm
  print-page-number = ##t
  top-system-spacing.minimum-distance = #14
  last-bottom-spacing.padding = #3
  print-first-page-number = ##t
  ragged-last-bottom = ##f
  ragged-right = ##f
  last-bottom-spacing.minimum-distance = #9
  system-system-spacing.basic-distance = #14
  system-system-spacing.minimum-distance = #10
  system-system-spacing.padding = #2.2
  markup-system-spacing.padding = #4
  score-markup-spacing.padding = #4
  oddHeaderMarkup = \markup \unless \on-first-page \fill-line {
    \with-color #ink \sans \bold "HORIZONS"
    \with-color #sea \sans "Drum kit"
  }
  evenHeaderMarkup = \oddHeaderMarkup
  oddFooterMarkup = \markup \fill-line {
    \with-color #sea \sans \fontsize #-1 "GHOSTS OF FLESH     /     10"
    \with-color #ink \sans \fontsize #-1 "VOVA ZAKHAROV"
    \with-color #ink \sans \bold \fromproperty #'page:page-number-string
  }
  evenFooterMarkup = \oddFooterMarkup
  bookTitleMarkup = \markup \column {
    \fill-line {
      \with-color #ink \fontsize #7 \bold "Horizons"
      \with-color #sea \sans \bold \fontsize #1 "Drum kit"
    }
    \vspace #0.65
    \with-color #sea \draw-hline
    \vspace #0.6
    \fill-line {
      \with-color #ink \sans "12/8     /     Stems up for hands, down for kick"
      \with-color #ink \sans "Vova Zakharov"
    }
    \vspace #1.4
  }
}
\header { title = "Horizons" composer = "Vova Zakharov" tagline = ##f }
\layout {
  indent = 0\mm
  short-indent = 0\mm
  \context {
    \Score
    \override RehearsalMark.self-alignment-X = #LEFT
    \override RehearsalMark.break-align-symbols = #'(time-signature key-signature clef)
    \override RehearsalMark.padding = #1.9
    \override RehearsalMark.color = #sea
    \override BarNumber.color = #sea
    \override BarNumber.font-size = #-1
    \override MetronomeMark.font-size = #-1
    \override MetronomeMark.padding = #2.5
    \override InstrumentName.color = #ink
    \override InstrumentName.font-size = #-1
  }

}


\markup \with-color #sea \sans \bold \small "KIT KEY"
\score {
  \new DrumStaff \with {
    \remove "Time_signature_engraver"
    \override TextScript.font-size = #-1
    \override TextScript.font-family = #'sans
    \override TextScript.color = #ink
    \override TextScript.staff-padding = #1.8
    \override TextScript.self-alignment-X = #CENTER
  } \drummode {
    \cadenzaOn \stemDown
    bd4_"Kick" \stemUp sn_"Snare" ss_"Rim" hc_"Clap" \bar "|"
    tommh_"Tom 1" tomml_"Tom 2" toml_"Tom 3" tomfh_"Floor 1" tomfl_"Floor 2" \bar "|"
    hh_"Hat" hho_"Open" cymca_"Crash L" cymcb_"Crash R" \bar "|"
  }
  \layout {
    indent = 0
    ragged-right = ##f
    \context { \Score \omit BarNumber }
  }
}

hands = \drummode {
\time 12/8 \set Score.skipBars = ##t \tempo 4. = 123
\set Timing.beatStructure = 3,3,3,3
\mark \markup \sans \small \bold "A   Intro    0:00"
R1.*8 |
\bar "||"
\mark \markup \sans \small \bold "B   Band in    0:16"
cymca4. r4. r4. r4. |
R1.*1 |
cymcb4. r4. r4. r4. |
R1.*1 |
\break
cymca4. r4. r4. r4. |
R1.*1 |
cymcb4. r4. r4. r4. |
cymca4 tommh16 tommh16 tommh16 tommh16 tomml8 tomml8 tomml16 tomml16 tomml16 tomml16 tomml16 toml16 toml16 toml16 toml16 toml16 toml16 tomfh16 |
\break
\bar "||"
\mark \markup \sans \small \bold "C   Riff    0:31"
cymca4. r4. <sn hho>4. r4. |
hho4. r4. <sn hho>4. r4. |
hho4. r4. <sn hho>4. r4. |
hho4. r4. <sn hho>4. r8 sn4 |
\break
cymca4. r4. <sn hho>4. r8 hh4 |
hho4. r4. <sn hho>4. r8 hh4 |
cymca4. r8 hh4 <sn hho>4. r4. |
hho4. r4. <sn hho>4 hh16 tommh16 r8 toml16 toml16 toml16 tomfh16 |
\break
\bar "||"
\mark \markup \sans \small \bold "D   Repeat    0:47"
cymcb4. r8 hh4 <sn hho>4. r8 hh4 |
hho4. r8 hh4 <sn hho>4. r4. |
cymcb4. r4. <sn hho>4. r4. |
hho4. r4. <sn hho>4. r8 sn4 |
\break
hho4. r4. <sn hho>4. r8 hh4 |
hho4. r4. <sn hho>4. r8 sn4 |
cymcb4. r4. <sn hho>4. r8 hh4 |
sn4 sn8 r8 sn4 sn4 tomfh8 tomfh8 hho8 tomfh8 |
\break
\bar "||"
\mark \markup \sans \small \bold "E   Drop    1:03"
cymcb4. r4. r4. r4. |
\pageBreak
R1.*7 |
\bar "||"
\mark \markup \sans \small \bold "F   Build    1:18"
r4 ss8 ss8 ss8 ss8 hc4 ss8 ss8 ss8 ss8 |
r4 ss8 ss8 ss8 ss8 hc4. ss4 ss8 |
r4. r4. hc4 ss8 r4. |
r4. r4. r8 tomfh8 toml8 tomfh8 tomfh8 tomfh8 |
\break
cymca4. r4. sn4 hh8 r4. |
hh4 hh8 r8 hh4 sn4 hh8 r8 hh4 |
hh4 hh8 r8 hh4 sn4 hh8 r8 hh4 |
hh4. r4. r4. r4. |
\break
\bar "||"
\mark \markup \sans \small \bold "G   Chorus    1:34"
cymca4. r4. <sn hho>4. r4. |
hho4. r4. <sn hho>4. r4. |
hho4. r4. <sn hho>4. r4. |
hho4. r4. <sn cymcb>4. r8 sn4 |
\break
cymcb4. r4. <sn hho>4. r4. |
hho4. r8 hh4 <sn hho>4. r4. |
hho4. r8 hh4 <sn hho>4. r4. |
hho4. r4. <sn hho>4. r4. |
\break
\bar "||"
\mark \markup \sans \small \bold "H   Chorus II    1:50"
cymca4. r4. <sn hho>4. r4. |
hho4. r4. <sn hho>4. r8 hh4 |
hho4. r8 hh4 <sn hho>4. r8 hh4 |
hho4. r8 hh4 <sn cymcb>4. r8 sn4 |
\break
cymcb4. r4. <sn hho>4. r4. |
hho4. r4. <sn hho>4. r4. |
hho4. r4. <sn hho>4. r8 hh4 |
hho4. r4. <sn hho>4. r4. |
\break
\bar "||"
\mark \markup \sans \small \bold "J   Break    2:05"
<toml cymca>4 tomfh8 r8 tomfl4 <sn cymcb>4. r4. |
tomfh4 tomfh8 tomfh8 tomfh4 cymca4. r4. |
cymca4. r4. <sn cymcb>4. r4. |
<sn cymca>8 sn8 sn8 sn8 tomfh4 <sn cymcb>4. sn4. |
\break
cymca4. r4. <sn cymcb>4 ss8 r4. |
cymca4. r4. <sn cymcb>4. r4. |
cymca4. r4. <sn cymcb>4. r4. |
cymca4. r4. <sn cymcb>4 tomfh8 tomfh8 tomfh8 tomfh8 |
\break
\bar "||"
\mark \markup \sans \small \bold "K   Coda    2:21"
cymca4. r4. r4. r4. |
R1.*13 |
\bar "|." }
foot = \drummode {
s1.*8 |
bd4. s4. s4. s4. |
s1.*1 |
bd4. s4. s4. s4. |
s1.*1 |
bd4. s4. s4. s4. |
s1.*1 |
bd4. s4. s4. s4. |
bd4. s4. s4. s4. |
bd4 bd8 bd4 bd8 r4 bd8 bd4 bd8 |
bd4 bd8 bd4 bd8 r4 bd8 bd4 bd8 |
bd4 bd8 bd4 bd8 r4 bd8 bd4 bd8 |
bd4 bd8 bd4 bd8 r4 bd8 bd4 bd8 |
bd4 bd8 bd4 bd8 r4 bd8 bd4 bd8 |
bd4 bd8 bd4 bd8 r4 bd8 bd4 bd8 |
bd4 bd8 bd4 bd8 r4 bd8 bd4 bd8 |
bd4 bd8 bd4 bd8 r8 bd4 bd16 bd4 r16 |
bd4 bd8 bd4 bd8 r4 bd8 bd4 bd8 |
bd4 bd8 bd4 bd8 r4 bd8 bd4 bd8 |
bd4 bd8 bd4 bd8 r4 bd8 bd4 bd8 |
bd4 bd8 bd4 bd8 r4 bd8 bd4 bd8 |
bd4 bd8 bd4 bd8 r4 bd8 bd4 bd8 |
bd4 bd8 bd4 bd8 r4 bd8 bd4 bd8 |
bd4 bd8 bd4 bd8 r4 bd8 bd4 bd16 bd16 |
s1. |
bd4. s4. s4. s4. |
s1.*7 |
bd4. s4. s4. s4. |
bd4. s4. s4. s4. |
bd4. s4. s4. s4. |
bd4. s4. bd4. s4. |
bd4. s4. s4. s4. |
bd4. s4. s4. s4. |
bd4. s4. s4. s4. |
bd4. s4. s4. s4. |
bd4. s4. s4. s4. |
bd4. s4. s4. s4. |
bd4. s4. s4. s4. |
bd4. s4. s4. s4. |
bd4. s4. s4. s4. |
bd4. s4. s4. s4. |
bd4. s4. s4. s4. |
bd4. s4. s4. s4. |
bd4. s4. s4. s4. |
bd4. s4. s4. s4. |
bd4. s4. s4. s4. |
bd4. s4. s4. s4. |
bd4. s4. s4. s4. |
bd4. s4. s4. s4. |
bd4. s4. s4. s4. |
bd4. s4. s4. s4. |
bd4. s4. s4. s4. |
s4. s4. bd4. s4. |
bd4 bd8 r8 bd4 s4. s4. |
s4. r4 bd16 bd16 r8 bd8 bd8 r8 bd4 |
bd4 bd8 r8 bd4 s4. s4. |
bd4 bd8 r8 bd4 s4. s4. |
bd4 bd8 r8 bd4 r4 bd8 r8 bd4 |
bd4 bd8 r8 bd8 bd16 bd16 r8 bd4 s4. |
bd4. s4. s4. s4. |
s1.*13 |
}
\score {
  \new DrumStaff <<
    \new DrumVoice { \voiceOne \hands }
    \new DrumVoice { \voiceTwo \foot }
  >>
}
