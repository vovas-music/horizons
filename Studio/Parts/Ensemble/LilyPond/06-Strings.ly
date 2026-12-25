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
    \with-color #sea \sans "Strings"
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
      \with-color #sea \sans \bold \fontsize #1 "Strings"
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
\with { instrumentName = \markup \sans \bold "Str. I" shortInstrumentName = \markup \sans "Str. I" }
{
\clef "treble" \time 12/8
\set Score.skipBars = ##t
\key a \minor
\tempo 4. = 123
\mark \markup \sans \fontsize #-1 \bold "A   Intro"
R1.*8 |
\bar "||"
\mark \markup \sans \fontsize #-1 \bold "B   Band in"
r2. c''4. e'4.~ |
e'4.~ e'4 r8 c''4. b'4.~ |
<e'~ b'~>8 <e'~ g' b'>4. e'4.~ <e'~ fis'~>4 <e'~ fis'~>4. |
<e'~ fis'~>4. <e'~ fis'~>8 <e'~ fis'~ g'~>4 <e'~ fis'~ g'~>4. <e'~ fis' g'~>8 <e' g'>8 r8 |
\break
f'2.~ f'4~ <f'~ a'~>8 <f'~ a'~>4. |
<f'~ a'~>4 <d'~ f'~ a'~>8 <d'~ f'~ a'~>4. <d'~ f'~ a'~>4. <d'~ f'~ a'>4 <d' f'>8 |
r4 <e'~ g'~>8 <e'~ g'~>4. <e'~ g'>4. e'4 b'8~ |
b'4~ <fis'~ b'~>8 <fis'~ b'~>4. <fis'~ b'>4. fis'8 r4 |
\break
\break
\bar "||"
\mark \markup \sans \fontsize #-1 \bold "C   Riff"
r8 e'4~ e'4.~ e'4.~ e'8~ <e' b'~>8 b'8~ |
b'4~ <e'~ b'~>8 <e'~ b'~>4. <e'~ b'~ c''>4 <e' b'~>4. b'8 |
e'8~ <e'~ b'~>4 <e'~ b'~>4. <e'~ b'~ fis''~>2. |
<e'~ b'~ fis''~>2. <e'~ b'~ fis''>8 <e'~ b'~>4 <e' b'>4. |
\break
r8 <d'~ f'~ a'~>4 <d'~ f'~ a'~>4. <d'~ f'~ a'~>4. <d'~ f'~ a'~>4 <d'~ f'~ a'~ c''>8 |
<d'~ f'~ a'~>2. <d'~ f'~ a'~>4. <d' f'~ a'>4 <f' c''~>8 |
<c'~ e'~ c''~>4. <c'~ e'~ c''~>8 <c'~ e'~ b'~ c''>8 <c'~ e'~ b'>8 <c'~ e'~>8 <c'~ e'~ g'~>4 <c' e' g'>4 r8 |
<e'~ b'~>2. <e'~ b'~>4 <e'~ fis' b'~>4 <e' b'>8 r8 |
\break
\break
\bar "||"
\mark \markup \sans \fontsize #-1 \bold "D   Repeat"
e'4.~ e'8 r4 r4. r8 b'4~ |
b'4. r4. r2. |
r2. r8 b'4.~ <e'~ b'~>4 |
<e'~ b'~>2. <e'~ g' b'~>4. <e' b'>4. |
\break
<f'~ a'~>4 <f'~ a'~ c''~>8 <f'~ a'~ c''~>4. <f'~ a'~ c''~>4 <f'~ a'~ c''~ d''~>4. <d'~ f'~ a'~ c''~ d''~>8 |
<d' f'~ a'~ c'' d''~>2. <f'~ a'~ d''~>4. <f'~ a'~ d''>8 <f' a'~ c''~>8 <a' c''~>8 |
c''4~ <g' c''>4 r4 <c'~ g'~>4. <c' g' b'~>4 b'8~ |
<e'~ b'~>4 <e' b' b''~>8 b''8 r4 r2. |
\break
\break
\bar "||"
\mark \markup \sans \fontsize #-1 \bold "E   Drop"
R1.*8 |
\bar "||"
\mark \markup \sans \fontsize #-1 \bold "F   Build"
R1.*8 |
\bar "||"
\mark \markup \sans \fontsize #-1 \bold "G   Chorus"
R1.*7 |
r2. r4. r4 <e''~ b''~>8 |
\break
\break
\bar "||"
\mark \markup \sans \fontsize #-1 \bold "H   Chorus II"
<e''~ b''~>4 <e'~ e''~ b''~>4 <e'~ a'~ e'' b''~>8 <e'~ a'~ b''~>4 <e'~ a'~ d''~ b''~>8 <d'~ e' a'~ d''~ b''>8 <d' a'~ d''~>8 <a'~ d''~>8 <e'~ a'~ c''~ d''~>8 |
<e'~ a'~ c''~ d''>8 <e'~ a'~ c''~>4 <e'~ a'~ c''~>4. <e'~ a'~ c''>4. <e' a'>4. |
r8 b'4~ b'4 r8 r2. |
R1.*5 |
\bar "||"
\mark \markup \sans \fontsize #-1 \bold "J   Break"
r2. <e''~ a''~ c'''~>4. <e''~ a'' c'''>4 e''8 |
r2. r8 <g''~ c'''>4 g''4 r8 |
e''8~ <b'~ e''>4. b'4~ <b' c''~ g''~ c'''~>4 <c''~ g''~ c'''~>8 <c''~ g''~ c'''~>4. |
<c'' g'' c'''>4 <b' fis''~>4. fis''8 <g''~ c'''~>4 <g''~ b''~ c'''>8 <g''~ b''>4 g''8~ |
\break
<f''~ g''~>8 <f''~ g'' a''~>8 <c''~ f''~ a''~>8 <c''~ f'' a''>4. <c'' d''~ g''~>8 <d'' g''~>8 <f''~ g'' a''~ c'''~>4 <f''~ a''~ c'''~>4 |
<f'' a''~ c'''~>2. <a'' c'''~>8 c'''8~ <b'' c'''~>4 <a''~ c'''>4 |
<g''~ a''~ c'''~>8 <c''~ g''~ a'' c'''~>8 <c''~ g''~ c'''~>8 <c'' g''~ c'''~>4. <g''~ c'''~>8 <e''~ g''~ c'''~>4. <e'' g''~ a''~ c'''~>4 |
<g''~ a'' c'''>8 <d'' g''~>8 <g'' b''>4 c''4 b''8~ <fis''~ b''~>4 <fis''~ b''>4 fis''8 |
\break
\break
\bar "||"
\mark \markup \sans \fontsize #-1 \bold "K   Coda"
r8 c'''4 r4. r2. |
R1.*13 |
\bar "|." }
\new Staff
\with { instrumentName = \markup \sans \bold "Str. II" shortInstrumentName = \markup \sans "Str. II" }
{
\clef "bass" \time 12/8
\set Score.skipBars = ##t
\key a \minor
R1.*8 |
R1. |
R1. |
r8 e4~ e4. r2. |
r8 e4.~ <e~ b~>4 <e~ b~>4. <e b>4 r8 |
R1. |
a2.~ a8~ <a,~ a~>4 <a,~ a>4 a,8 |
c2.~ c4.~ c4 r8 |
r4. r8 b4~ b4 r8 r4. |
e1.~ |
e4. r8 b4~ b2. |
<e~ b~>1. |
<e b>1. |
d8~ <d~ a~>4 <d~ a~>4. <d~ a~>2. |
<d~ a~>2. <d~ a~>4. <d~ a>4 d8 |
c2.~ c4.~ c8~ <c b~>4 |
<e~ b~>2. <e b~>4. b4 r8 |
r4. r8 e4~ e2.~ |
e8~ <a,~ e~>4 <a,~ e~>4. <a, e~>2. |
e4 r8 r8 e4~ e2.~ |
e4 r8 r4. r2. |
r8 d4~ d4.~ d2.~ |
d2.~ d4 r8 r4. |
r2. c4.~ c4 r8 |
R1. |
R1.*8 |
R1.*8 |
R1.*7 |
r2. r4. r8 e4~ |
e2.~ e8 r4 r4. |
r4. r8 a4. r4 r4. |
R1. |
R1.*5 |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1.*13 |
\bar "|." }
>>
}
