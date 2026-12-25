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
    \with-color #sea \sans "Picked guitar and lead"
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
      \with-color #sea \sans \bold \fontsize #1 "Picked guitar and lead"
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
\once \override TextScript.color = #ink
a'4 ^\markup \small \italic "let ring" e'4 b4 c''4 e'4 b4 |
b'4 e'4 b4 c''4 e'4 b4 |
g'4 e'4 b4 b'4 e'4 b4 |
a'4 e'4 b4 g'4 e'4 b4 |
\break
f'4 d'4 c'4 a'4 d'4 c'4 |
f'4 d'4 c'4 f'4 d'4 c'4 |
e'4 c'4 b4 e'4 c'4 b4 |
c''4 b'4 g'4 e'4 b4 g4 |
\break
\break
\bar "||"
\mark \markup \sans \fontsize #-1 \bold "B   Band in"
a'4 e'4 b4 c''4 e'4 b4 |
b'4 e'4 b4 c''4 e'4 b4 |
g'4 e'4 b4 b'4 e'4 b4 |
a'4 e'4 b4 g'4 e'4 b4 |
\break
f'4 d'4 c'4 a'4 d'4 c'4 |
f'4 d'4 c'4 f'4 d'4 c'4 |
e'4 c'4 b4 e'4 c'4 b4 |
c''4 b'4 g'4 e'4 b4 g4 |
\break
\break
\bar "||"
\mark \markup \sans \fontsize #-1 \bold "C   Riff"
a'4 e'4 b4 c''4 e'4 b4 |
b'4 e'4 b4 c''4 e'4 b4 |
g'4 e'4 b4 b'4 e'4 b4 |
a'4 e'4 b4 g'4 e'4 b4 |
\break
f'4 d'4 c'4 a'4 d'4 c'4 |
f'4 d'4 c'4 f'4 d'4 c'4 |
e'4 c'4 b4 e'4 c'4 b4 |
c''4 b'4 g'4 e'4 b4 g4 |
\break
\break
\bar "||"
\mark \markup \sans \fontsize #-1 \bold "D   Repeat"
a'4 e'4 b4 c''4 e'4 b4 |
b'4 e'4 b4 c''4 e'4 b4 |
g'4 e'4 b4 b'4 e'4 b4 |
a'4 e'4 b4 g'4 e'4 b4 |
\break
f'4 d'4 c'4 a'4 d'4 c'4 |
f'4 d'4 c'4 f'4 d'4 c'4 |
e'4 c'4 b4 e'4 c'4 b4 |
c''4 b'4 g'4 e'4 b4 r4 |
\pageBreak
\bar "||"
\mark \markup \sans \fontsize #-1 \bold "E   Drop"
<a,~ a~ c' e'~>4 ^\markup \small \italic "clean" <a,~ a~ e'~>8 <a,~ a~ e'~>4. <a, a e'>2. |
<e a c' e'>2. <a~ c'~ e'~>2. |
<a c' e'>4. r4. <a,~ a~ c'~ e'~>2. |
<a, a c' e'>2. <a c' e'>4. r4. |
<a d' f'>2. <d'~ f'~>4. <d' f'>8 c''4 |
<f f'>2. <f' c''>2. |
<c'~ e'~>2. <c' e'>4 r8 r4. |
<b e'>8 r4 r4. r2. |
\break
\bar "||"
\mark \markup \sans \fontsize #-1 \bold "F   Build"
R1.*1 |
c''2.~ c''8 r4 r4. |
r2. r4. r4 e'8 |
b'4.~ b'8 e'4 r4 c''4. r8 |
R1.*4 |
\bar "||"
\mark \markup \sans \fontsize #-1 \bold "G   Chorus"
R1.*8 |
\bar "||"
\mark \markup \sans \fontsize #-1 \bold "H   Chorus II"
R1.*8 |
\bar "||"
\mark \markup \sans \fontsize #-1 \bold "J   Break"
r2. ^\markup \small \italic "lead" c''2. |
c''4.~ c''8 r4 c''4. b'8 a'4 |
<e' b'>2. <g' c'' e''>2. |
c''4 b'8~ b'4. c''4 b'4 g'4 |
c''4.~ c''8 c''4~ c''4 c''8~ c''4. |
f''4. r4. c''4 b'4 a'4 |
c''4.~ c''8 c''4 c''8 e''4~ e''4. |
<d'' g''>4 b'4 c''4 b'4 <g' b'>4 b'4 |
\break
\bar "||"
\mark \markup \sans \fontsize #-1 \bold "K   Coda"
c''4.~ c''8 r4 r2. |
R1.*13 |
\bar "|." }
>>
}
