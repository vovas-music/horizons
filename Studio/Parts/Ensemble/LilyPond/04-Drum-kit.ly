\version "2.24.4"
#(set-global-staff-size 18)
#(set-default-paper-size "a4")
ink = #(rgb-color 0.06 0.19 0.24)
sea = #(rgb-color 0.04 0.40 0.40)
\paper {
  left-margin = 17\mm
  right-margin = 15\mm
  top-margin = 13\mm
  bottom-margin = 15\mm
  print-page-number = ##t
  print-first-page-number = ##t
  ragged-last-bottom = ##t
  ragged-right = ##f
  last-bottom-spacing.minimum-distance = #9
  system-system-spacing.basic-distance = #17
  system-system-spacing.minimum-distance = #13
  system-system-spacing.padding = #3.5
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
      \with-color #ink \sans "A minor   /   Compound time"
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

\score {
<<
\new DrumStaff
\drummode {
\clef "percussion" \time 12/8
\set Score.skipBars = ##t
\tempo 4. = 123
\mark \markup \sans \fontsize #-1 \bold "A   Intro"
R1.*8 |
\bar "||"
\mark \markup \sans \fontsize #-1 \bold "B   Band in"
<bd cymca>4. r4. r2. |
R1.*1 |
<bd cymcb>4. r4. r2. |
R1.*1 |
<bd cymca>4. r4. r2. |
R1.*1 |
<bd cymcb>4. r4. r2. |
<bd cymca>4 tommh16 tommh16 tommh16 tommh16 tomml8 tomml8 tomml16 tomml16 tomml16 tomml16 tomml16 toml16 toml16 toml16 toml16 toml16 toml16 tomfh16 |
\break
\bar "||"
\mark \markup \sans \fontsize #-1 \bold "C   Riff"
<bd cymca>4 bd8 bd4 bd8 <sn hho>4 bd8 bd4 bd8 |
<bd hho>4 bd8 bd4 bd8 <sn hho>4 bd8 bd4 bd8 |
<bd hho>4 bd8 bd4 bd8 <sn hho>4 bd8 bd4 bd8 |
<bd hho>4 bd8 bd4 bd8 <sn hho>4 bd8 bd8 sn8 bd8 |
<bd cymca>4 bd8 bd4 bd8 <sn hho>4 bd8 bd8 hh8 bd8 |
<bd hho>4 bd8 bd4 bd8 <sn hho>4 bd8 bd8 hh8 bd8 |
<bd cymca>4 bd8 bd8 hh8 bd8 <sn hho>4 bd8 bd4 bd8 |
<bd hho>4 bd8 bd4 bd8 <sn hho>8 bd8 hh16 tommh16 bd16 bd16 toml16 toml16 toml16 tomfh16 |
\break
\bar "||"
\mark \markup \sans \fontsize #-1 \bold "D   Repeat"
<bd cymcb>4 bd8 bd8 hh8 bd8 <sn hho>4 bd8 bd8 hh8 bd8 |
<bd hho>4 bd8 bd8 hh8 bd8 <sn hho>4 bd8 bd4 bd8 |
<bd cymcb>4 bd8 bd4 bd8 <sn hho>4 bd8 bd4 bd8 |
<bd hho>4 bd8 bd4 bd8 <sn hho>4 bd8 bd8 sn8 bd8 |
<bd hho>4 bd8 bd4 bd8 <sn hho>4 bd8 bd8 hh8 bd8 |
<bd hho>4 bd8 bd4 bd8 <sn hho>4 bd8 bd8 sn8 bd8 |
<bd cymcb>4 bd8 bd4 bd8 <sn hho>4 bd8 bd8 hh8 bd16 bd16 |
sn4 sn8 r8 sn4 sn4 tomfh8 tomfh8 hho8 tomfh8 |
\break
\bar "||"
\mark \markup \sans \fontsize #-1 \bold "E   Drop"
<bd cymcb>4. r4. r2. |
R1.*7 |
\bar "||"
\mark \markup \sans \fontsize #-1 \bold "F   Build"
bd4 ss8 ss8 ss8 ss8 hc4 ss8 ss8 ss8 ss8 |
bd4 ss8 ss8 ss8 ss8 hc4. ss4 ss8 |
bd4. r4. hc4 ss8 r4. |
bd4. r4. bd8 tomfh8 toml8 tomfh8 tomfh8 tomfh8 |
<bd cymca>4. r4. sn4 hh8 r4. |
<bd hh>4 hh8 r8 hh4 sn4 hh8 r8 hh4 |
<bd hh>4 hh8 r8 hh4 sn4 hh8 r8 hh4 |
<bd hh>4. r4. r2. |
\break
\bar "||"
\mark \markup \sans \fontsize #-1 \bold "G   Chorus"
<bd cymca>4. r4. <sn hho>4. r4. |
<bd hho>4. r4. <sn hho>4. r4. |
<bd hho>4. r4. <sn hho>4. r4. |
<bd hho>4. r4. <sn cymcb>4. r8 sn4 |
<bd cymcb>4. r4. <sn hho>4. r4. |
<bd hho>4. r8 hh4 <sn hho>4. r4. |
<bd hho>4. r8 hh4 <sn hho>4. r4. |
<bd hho>4. r4. <sn hho>4. r4. |
\break
\bar "||"
\mark \markup \sans \fontsize #-1 \bold "H   Chorus II"
<bd cymca>4. r4. <sn hho>4. r4. |
<bd hho>4. r4. <sn hho>4. r8 hh4 |
<bd hho>4. r8 hh4 <sn hho>4. r8 hh4 |
<bd hho>4. r8 hh4 <sn cymcb>4. r8 sn4 |
<bd cymcb>4. r4. <sn hho>4. r4. |
<bd hho>4. r4. <sn hho>4. r4. |
<bd hho>4. r4. <sn hho>4. r8 hh4 |
<bd hho>4. r4. <sn hho>4. r4. |
\break
\bar "||"
\mark \markup \sans \fontsize #-1 \bold "J   Break"
<bd toml cymca>4 tomfh8 r8 tomfl4 <sn cymcb>4. r4. |
tomfh4 tomfh8 tomfh8 tomfh4 <bd cymca>4. r4. |
<bd cymca>4 bd8 r8 bd4 <sn cymcb>4. r4. |
<sn cymca>8 sn8 sn8 sn8 tomfh8 bd16 bd16 <sn cymcb>8 bd8 bd8 sn8 bd4 |
<bd cymca>4 bd8 r8 bd4 <sn cymcb>4 ss8 r4. |
<bd cymca>4 bd8 r8 bd4 <sn cymcb>4. r4. |
<bd cymca>4 bd8 r8 bd4 <sn cymcb>4 bd8 r8 bd4 |
<bd cymca>4 bd8 r8 bd8 bd16 bd16 <sn cymcb>8 bd8 tomfh8 tomfh8 tomfh8 tomfh8 |
\break
\bar "||"
\mark \markup \sans \fontsize #-1 \bold "K   Coda"
<bd cymca>4. r4. r2. |
R1.*13 |
\bar "|." }
>>
}
\markup \column {
          \vspace #1.2
          \with-color #sea \sans \bold "DRUM KEY"
          \vspace #0.4
          \sans \small "Cross on the snare line = rim. Triangle = clap. Hat with circle = open."
          \sans \small "The two crashes share the top space. The MIDI file retains their assignments."
        }
