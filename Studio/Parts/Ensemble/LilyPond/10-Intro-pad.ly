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
    \with-color #sea \sans "Intro pad"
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
      \with-color #sea \sans \bold \fontsize #1 "Intro pad"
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
\new Staff
{
\clef "treble" \time 12/8
\set Score.skipBars = ##t
\key a \minor
\tempo 4. = 123
\mark \markup \sans \fontsize #-1 \bold "A   Intro"
r8 a'4~ <e'~ a'~>4 <b~ e'~ a'~>4 <b~ e'~ a'~ c''~>4 <b~ e'~ a'~ c''~>4. |
<b~ e'~ a'~ c''~>2. <b~ e'~ a'~ c''~>4. <b~ e'~ a'~ c''>8 <b~ e'~ a'>4 |
<b~ e'~ g'~>2. <b~ e'~ g'~>4 <b~ e'~ g'~ b'~>8 <b~ e'~ g'~ b'~>4. |
<b~ e'~ g'~ b'~>4. <b~ e'~ g'~ b'>4 <b e'~ g'~>4. <e' g'>4 r4 |
f'8~ <d'~ f'~>4 <c'~ d'~ f'~>4. <c'~ d'~ f'~ a'~>2. |
<c'~ d'~ f'~ a'>8 <c'~ d'~ f'~>4 <c'~ d'~ f'~>4. <c'~ d'~ f'~>4. <c'~ d' f'~>8 <c'~ f'>8 c'8~ |
<c'~ e'~>4. <c'~ e'~>8 <b~ c'~ e'~>4 <b~ c'~ e'~>4. <b~ c' e'~>8 <b~ e'~>4 |
<b~ e'~ c''~>4. <b~ e'~ c''~>8 <b~ e'~ g'~ c''>8 <b~ e'~ g'~>8 <b~ e'~ g'~>4. <b~ e' g'>8 b8 r8 |
\break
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
R1.*14 |
\bar "|." }
>>
}
