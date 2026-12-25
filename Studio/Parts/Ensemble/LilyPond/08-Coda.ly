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
    \with-color #sea \sans "Coda"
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
      \with-color #sea \sans \bold \fontsize #1 "Coda"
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
  indent = 18\mm
  short-indent = 16\mm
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
\new StaffGroup <<
\new Staff
\with { instrumentName = \markup \sans \bold "Coda I" shortInstrumentName = \markup \sans "Coda I" }
{
\clef "treble" \time 12/8
\set Score.skipBars = ##t
\key a \minor
\tempo 4. = 123
\mark \markup \sans \fontsize #-1 \bold "A   Intro"
R1.*8 |
\bar "||"
\mark \markup \sans \fontsize #-1 \bold "B   Band in"
R1.*8 |
\bar "||"
\mark \markup \sans \fontsize #-1 \bold "C   Riff"
R1.*8 |
\bar "||"
\mark \markup \sans \fontsize #-1 \bold "D   Repeat"
R1.*8 |
\bar "||"
\mark \markup \sans \fontsize #-1 \bold "E   Drop"
R1.*8 |
\bar "||"
\mark \markup \sans \fontsize #-1 \bold "F   Build"
R1.*8 |
\bar "||"
\mark \markup \sans \fontsize #-1 \bold "G   Chorus"
R1.*8 |
\bar "||"
\mark \markup \sans \fontsize #-1 \bold "H   Chorus II"
R1.*8 |
\bar "||"
\mark \markup \sans \fontsize #-1 \bold "J   Break"
R1.*8 |
\bar "||"
\mark \markup \sans \fontsize #-1 \bold "K   Coda"
R1.*1 |
d'4.~ d'8 r4 r2. |
r4. c''4. r2. |
R1. |
\break
r4. r8 c''4~ c''4.~ c''8 r4 |
r2. r8 f''4 r4. |
R1. |
r2. r4. r4 b''8~ |
\break
b''4.~ b''8 r4 r2. |
r4 <a''~ e'''~>8 <a''~ e'''~>4. <a''~ e'''~>2. |
<a''~ e'''~>4. <a''~ e'''>8 a''4~ a''2. |
R1. |
\break
R1. |
R1.*1 |
\bar "|." }
\new Staff
\with { instrumentName = \markup \sans \bold "Coda II" shortInstrumentName = \markup \sans "Coda II" }
{
\clef "bass" \time 12/8
\set Score.skipBars = ##t
\key a \minor
R1.*8 |
R1.*8 |
R1.*8 |
R1.*8 |
R1.*8 |
R1.*8 |
R1.*8 |
R1.*8 |
R1.*8 |
R1.*1 |
g4.~ g4 r8 r4. g4 r8 |
f2.~ f4. r4. |
e2.~ e4.~ e4 r8 |
a,2.~ a,4.~ a,4 r8 |
r8 <d~ a~>4 <d~ a~>4. <d~ a~>4. <d~ a>8 d4 |
r8 c4~ <c~ f~>4. <c~ f>4 c8~ c4. |
r8 e4~ e4.~ e2.~ |
e4.~ e8 r4 r4 a,8~ a,4.~ |
a,8 r4 r8 a,4~ a,2.~ |
a,1.~ |
a,2.~ a,8~ <a,~ e~>4 <a, e~>4. |
e8 r4 r4. r2. |
R1.*1 |
\bar "|." }
>>
}
