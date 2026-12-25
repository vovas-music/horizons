\version "2.24.4"
#(set-global-staff-size 18)
#(set-default-paper-size "a4")
ink = #(rgb-color 0.06 0.19 0.24)
sea = #(rgb-color 0.04 0.40 0.40)
\header { title = "Horizons" composer = "Vova Zakharov" tagline = ##f }
\paper {
  left-margin = 16\mm
  right-margin = 16\mm
  top-margin = 12\mm
  bottom-margin = 13\mm
  print-first-page-number = ##t
  ragged-last-bottom = ##f
  ragged-right = ##f
  top-system-spacing.minimum-distance = #10
  last-bottom-spacing.minimum-distance = #12
  system-system-spacing.basic-distance = #16
  system-system-spacing.minimum-distance = #11
  system-system-spacing.padding = #2.5
  oddHeaderMarkup = \markup \unless \on-first-page \fill-line {
    \with-color #ink \sans \bold "HORIZONS  /  II    /    Rhythm guitar"
    \with-color #sea \sans \bold "Standard notation"
  }
  evenHeaderMarkup = \oddHeaderMarkup
  oddFooterMarkup = \markup \fill-line {
    \with-color #sea \sans \small "VOVA ZAKHAROV"
    \with-color #sea \sans \bold "Guitar II"
    \with-color #ink \sans \bold \fromproperty #'page:page-number-string
  }
  evenFooterMarkup = \oddFooterMarkup
  bookTitleMarkup = \markup \column {
    \fill-line {
      \with-color #ink \fontsize #6 \bold "Horizons"
      \with-color #sea \sans \bold \fontsize #1 "II    /    Rhythm guitar"
    }
    \vspace #0.55
    \with-color #sea \draw-hline
    \vspace #0.55
    \fill-line {
      \with-color #ink \sans \bold "A minor   /   Standard notation"
      \with-color #ink \sans "Sounds one octave lower"
    }
    \vspace #0.4
    \sans \small "Hold the first three chords through their barlines. Both rhythm takes follow this part."
    \vspace #0.9
  }
}
\layout {
  indent = 0\mm
  \context {
    \Score
    \override RehearsalMark.self-alignment-X = #LEFT
    \override RehearsalMark.break-align-symbols = #'(time-signature key-signature clef)
    \override RehearsalMark.padding = #2.2
    \override RehearsalMark.color = #sea
    \override BarNumber.color = #sea
    \override BarNumber.font-size = #-1
    \override BarNumber.padding = #2.5
    \override MetronomeMark.font-size = #-1
    \override MetronomeMark.padding = #2.2
  }

}

music = {
\time 12/8 \set Score.skipBars = ##t
\set Score.currentBarNumber = #1
\tempo 4. = 123
\mark \markup \sans \small \bold "A   Intro    0:00"
R1.*8 |
\bar "||"
\mark \markup \sans \small \bold "B   Band in    0:16"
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
\mark \markup \sans \small \bold "C   Riff    0:31"
<a, e a>4 <a, e>8 <a, e a>4 <a, e>8 <a, e a>4 <a, e>8 <a, e a>4 <a, e>8 |
<a, e a>4 <a, e>8 <a, e a>4 <a, e>8 <a, e a>4 <a,~ e~ a~>8 <a, e a>4 <a, e>8 |
<e,~ b,~ e~ b~>4. <e, b, e b>4 <e,~ b,~ e~ b~>8 <e, b, e b>4 <e, b,>8 <e, b, e b>4 <e, b,>8 |
<e, b, e b>4 <e, b,>8 <e, b, e b>4 <e, b,>8 <e, b, e b>4 <e, b,>8 <e, b, e b>4. |
\break
<d a d'>4 <d~ a~ d'~>8 <d a d'>4 <d a>8 <d a d'>4 <d a>8 <d a d'>4 <d a>8 |
<d a d'>4 <d a>8 <d a d'>4 <d a>8 <d a d'>4 <d~ a~ d'~>8 <d a d'>4 <d a>8 |
<c g c'>4 <c g>8 <c g c'>4. <c g c'>4 <c~ g~ c'~>8 <c g c'>4 <c g>8 |
<c g c'>4 <e, b,>8 <e,~ b,~ e~ b~>4. <e, b, e b>4 <e, b,>8 <e, b, e b>4 <e, b,>8 |
\break
\bar "||"
\mark \markup \sans \small \bold "D   Repeat    0:47"
<a,~ e~ a~>4. <a, e a>4 <a,~ e~ a~>8 <a, e a>4 <a, e>8 <a, e a>4. |
<a, e a>4 <a, e>8 <a, e a>4. <a, e a>4 <a, e>8 <a, e a>4 <a, e>8 |
<e, b, e b>4 <e, b,>8 <e, b, e b>4 <e, b,>8 <e, b, e b>4 <e, b,>8 <e, b, e b>4 <e, b,>8 |
<e, b, e b>4 <e,~ b,~ e~ b~>8 <e, b, e b>4. <e, b, e b>4 <e, b,>8 <e, b, e b>4 <e, b,>8 |
\break
<d a d'>4 <d a>8 <d a d'>4 <d~ a~ d'~>8 <d a d'>4 <d a>8 <d a d'>4 <d a>8 |
<d a d'>4. <d a d'>4. <d a d'>4 <d a>8 <d a d'>4. |
<c g c'>4. <c g c'>4 <c~ g~ c'~>8 <c g c'>4 <c g>8 <c g c'>4. |
<c g c'>4 <e,~ b,~ e~ b~>8 <e,~ b,~ e~ b~>4. <e, b, e b>2. |
\break
\bar "||"
\mark \markup \sans \small \bold "E   Drop    1:03"
R1.*8 |
\bar "||"
\mark \markup \sans \small \bold "F   Build    1:18"
R1.*3 |
r2. <a e'>2. |
\break
<d' f'>4 <d'~ e'~ a'~>8 <d' e' a'>4. <d'~ e'~>4. <d' e'>8 <d' e'>4 |
<d' e' a'>4 <a~ e'~>8 <a e'>4. <d' e'>4 <a~ c'~ e'~>8 <a c' e'>8 <a e'>4 |
<c'~ e'~ g'~>4. <c' e' g'>8 <e' g'>4 <c' e' g'>4 <c'~ g'~>8 <c' g'>4. |
R1.*1 |
\pageBreak
\bar "||"
\mark \markup \sans \small \bold "G   Chorus    1:34"
<a,~ e~ a~>2. <a, e a>4 <b,~ fis~>8 <b, fis>8 <c g>4 |
<a, e a>4. <a, e>4 <a,~ e~>8 <a, e>2. |
<e,~ b,~ e~ b~>4. <e, b, e b>8 <e,~ b,~>4 <e, b,>8 <e,~ b,~>4 <e, b,>8 <e, b,>4 |
<e,~ b,~ e~ b~>4. <e, b, e b>4 <e, b,>8 <e, b,>2. |
\break
<d a d' f'>2. <d a>2. |
<d~ a~ d'~>2. <d a d'>4 <d~ a~>8 <d a>4. |
<c~ g~ c'~ e'~>4. <c g c' e'>4 <c~ g~>8 <c g>2. |
<e,~ b,~ e~ b~>2. <e, b, e b>4 <e,~ b,~>8 <e, b,>4. |
\break
\bar "||"
\mark \markup \sans \small \bold "H   Chorus II    1:50"
<a,~ e~ a~>4. <a, e a>4 <a,~ e~>8 <a, e>2. |
<a, e a>4. <a, e>4 <a,~ e~>8 <a, e>2. |
<e, b, e b>4. <e, b,>4 <e,~ b,~>8 <e, b,>4 <e,~ b,~>8 <e, b,>4. |
<e, b, e b>2. <e, b,>4. <e, b,>4 <e, b,>8 |
\break
<d~ a~ d'~>2. <d~ a~ d'~>4. <d a d'>4 <d a>8 |
<d~ a~ d'~>4. <d a d'>4 <d~ a~>8 <d a>2. |
<c~ g~ c'~ e'~>4. <c g c' e'>8 <c~ g~>4 <c~ g~>4. <c g>8 <c g>4 |
<e,~ b,~ e~ b~>2. <e, b, e b>4. <e, b,>4. |
\break
\bar "||"
\mark \markup \sans \small \bold "J   Break    2:05"
<e b>8 <a, e a>8 <a,~ e~ a~>8 <a, e a>8 <a, e a>4 <a c' e'>2. |
<a, a c'>4 <a, e a>8 <a, e a>4. <c g c'>4 b8~ b8 a4 |
<e, b, e b>4 <b,~ e~ b~>8 <b, e b>8 <e,~ b,~ e~ b~>4 <e, b, e b>8 r4 r4. |
<f f'>4 <e~ b~>8 <e b>4. c'4 b8~ b8 <g d'>4 |
\break
<d' f'>4 <a~ d'~>8 <a d'>8 <a d' f'>4 <a d'>4 <a~ d'~ f'~>8 <a~ d'~ f'~>4. |
<a d' f'>2. r2. |
<g c'>4 <g~ c'~>8 <g c'>8 <g c'>4 c'4 <g~ c'~>8 <g c'>8 g4 |
r4. r8 c'4 <b e'>4 b8~ b8 <b d'>4 |
\break
\bar "||"
\mark \markup \sans \small \bold "K   Coda    2:21"
R1.*14 |
\bar "|." }
\score {
\new Staff { \clef "treble_8" \key a \minor \music }
}
