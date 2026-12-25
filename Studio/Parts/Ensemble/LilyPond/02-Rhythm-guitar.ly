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
    \with-color #sea \sans "Rhythm guitar"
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
      \with-color #sea \sans \bold \fontsize #1 "Rhythm guitar"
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
\clef "treble_8" \time 12/8
\set Score.skipBars = ##t
\key a \minor
\tempo 4. = 123
\mark \markup \sans \fontsize #-1 \bold "A   Intro"
R1.*8 |
\bar "||"
\mark \markup \sans \fontsize #-1 \bold "B   Band in"
<a,~ e~ a~>1. |
<a, e a>1. |
<e,~ b,~ e~ b~>1. |
<e, b, e b>1. |
<d~ a~ d'~>1. |
<d a d'>1. |
<c g c'>1. |
<e, b, e b>1. |
\break
\bar "||"
\mark \markup \sans \fontsize #-1 \bold "C   Riff"
<a, e a>4 <a, e>8 <a, e a>4 <a, e>8 <a, e a>4 <a, e>8 <a, e a>4 <a, e>8 |
<a, e a>4 <a, e>8 <a, e a>4 <a, e>8 <a, e a>4 <a, e a>4. <a, e>8 |
<e,~ b,~ e~ b~>4. <e, b, e b>4 <e, b, e b>4. <e, b,>8 <e, b, e b>4 <e, b,>8 |
<e, b, e b>4 <e, b,>8 <e, b, e b>4 <e, b,>8 <e, b, e b>4 <e, b,>8 <e, b, e b>4. |
<d a d'>4 <d a d'>4. <d a>8 <d a d'>4 <d a>8 <d a d'>4 <d a>8 |
<d a d'>4 <d a>8 <d a d'>4 <d a>8 <d a d'>4 <d a d'>4. <d a>8 |
<c g c'>4 <c g>8 <c g c'>4. <c g c'>4 <c g c'>4. <c g>8 |
<c g c'>4 <e, b,>8 <e,~ b,~ e~ b~>4. <e, b, e b>4 <e, b,>8 <e, b, e b>4 <e, b,>8 |
\break
\bar "||"
\mark \markup \sans \fontsize #-1 \bold "D   Repeat"
<a,~ e~ a~>4. <a, e a>4 <a, e a>4. <a, e>8 <a, e a>4. |
<a, e a>4 <a, e>8 <a, e a>4. <a, e a>4 <a, e>8 <a, e a>4 <a, e>8 |
<e, b, e b>4 <e, b,>8 <e, b, e b>4 <e, b,>8 <e, b, e b>4 <e, b,>8 <e, b, e b>4 <e, b,>8 |
<e, b, e b>4 <e,~ b,~ e~ b~>8 <e, b, e b>4. <e, b, e b>4 <e, b,>8 <e, b, e b>4 <e, b,>8 |
<d a d'>4 <d a>8 <d a d'>4 <d a d'>4. <d a>8 <d a d'>4 <d a>8 |
<d a d'>4. <d a d'>4. <d a d'>4 <d a>8 <d a d'>4. |
<c g c'>4. <c g c'>4 <c g c'>4. <c g>8 <c g c'>4. |
<c g c'>4 <e,~ b,~ e~ b~>8 <e,~ b,~ e~ b~>4. <e, b, e b>2. |
\break
\bar "||"
\mark \markup \sans \fontsize #-1 \bold "E   Drop"
R1.*8 |
\bar "||"
\mark \markup \sans \fontsize #-1 \bold "F   Build"
R1.*3 |
r2. <a e'>2. |
<d' f'>4 <d'~ e'~ a'~>8 <d' e' a'>4. <d'~ e'~>4. <d' e'>8 <d' e'>4 |
<d' e' a'>4 <a~ e'~>8 <a e'>4. <d' e'>4 <a c' e'>4 <a e'>4 |
<c'~ e'~ g'~>4. <c' e' g'>8 <e' g'>4 <c' e' g'>4 <c'~ g'~>8 <c' g'>4. |
R1.*1 |
\pageBreak
\bar "||"
\mark \markup \sans \fontsize #-1 \bold "G   Chorus"
<a,~ e~ a~>2. <a, e a>4 <b, fis>4 <c g>4 |
<a, e a>4. <a, e>4 <a,~ e~>8 <a, e>2. |
<e,~ b,~ e~ b~>4. <e, b, e b>8 <e, b,>4. <e, b,>4. <e, b,>4 |
<e,~ b,~ e~ b~>4. <e, b, e b>4 <e, b,>8 <e, b,>2. |
<d a d' f'>2. <d a>2. |
<d~ a~ d'~>2. <d a d'>4 <d~ a~>8 <d a>4. |
<c~ g~ c'~ e'~>4. <c g c' e'>4 <c~ g~>8 <c g>2. |
<e,~ b,~ e~ b~>2. <e, b, e b>4 <e,~ b,~>8 <e, b,>4. |
\break
\bar "||"
\mark \markup \sans \fontsize #-1 \bold "H   Chorus II"
<a,~ e~ a~>4. <a, e a>4 <a,~ e~>8 <a, e>2. |
<a, e a>4. <a, e>4 <a,~ e~>8 <a, e>2. |
<e, b, e b>4. <e, b,>4 <e, b,>4. <e,~ b,~>8 <e, b,>4. |
<e, b, e b>2. <e, b,>4. <e, b,>4 <e, b,>8 |
<d~ a~ d'~>2. <d~ a~ d'~>4. <d a d'>4 <d a>8 |
<d~ a~ d'~>4. <d a d'>4 <d~ a~>8 <d a>2. |
<c~ g~ c'~ e'~>4. <c g c' e'>8 <c~ g~>4 <c~ g~>4. <c g>8 <c g>4 |
<e,~ b,~ e~ b~>2. <e, b, e b>4. <e, b,>4. |
\break
\bar "||"
\mark \markup \sans \fontsize #-1 \bold "J   Break"
<e b>8 <a, e a>8 <a, e a>4 <a, e a>4 <a c' e'>2. |
<a, a c'>4 <a, e a>8 <a, e a>4. <c g c'>4 b4 a4 |
<e, b, e b>4 <b, e b>4 <e, b, e b>4. r4 r4. |
<f f'>4 <e~ b~>8 <e b>4. c'4 b4 <g d'>4 |
<d' f'>4 <a d'>4 <a d' f'>4 <a d'>4 <a~ d'~ f'~>8 <a~ d'~ f'~>4. |
<a d' f'>2. r2. |
<g c'>4 <g c'>4 <g c'>4 c'4 <g c'>4 g4 |
r4. r8 c'4 <b e'>4 b4 <b d'>4 |
\break
\bar "||"
\mark \markup \sans \fontsize #-1 \bold "K   Coda"
R1.*14 |
\bar "|." }
>>
}
