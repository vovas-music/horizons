\version "2.24.4"
#(set-global-staff-size 15.0)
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
    \with-color #sea \sans "Full score"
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
      \with-color #sea \sans \bold \fontsize #1 "Full score"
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
  \context { \Staff \RemoveAllEmptyStaves } \context { \DrumStaff \RemoveAllEmptyStaves }
}

\score {
\new StaffGroup <<
\new Staff
\with { instrumentName = \markup \sans \bold "Gtr. I" shortInstrumentName = \markup \sans "Gtr. I" }
{
\clef "treble_8" \time 12/8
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
\break
\bar "||"
\mark \markup \sans \fontsize #-1 \bold "E   Drop"
<a,~ a~ c' e'~>4 ^\markup \small \italic "clean" <a,~ a~ e'~>8 <a,~ a~ e'~>4. <a, a e'>2. |
<e a c' e'>2. <a~ c'~ e'~>2. |
<a c' e'>4. r4. <a,~ a~ c'~ e'~>2. |
<a, a c' e'>2. <a c' e'>4. r4. |
\break
<a d' f'>2. <d'~ f'~>4. <d' f'>8 c''4 |
<f f'>2. <f' c''>2. |
<c'~ e'~>2. <c' e'>4 r8 r4. |
<b e'>8 r4 r4. r2. |
\break
\bar "||"
\mark \markup \sans \fontsize #-1 \bold "F   Build"
R1. |
c''2.~ c''8 r4 r4. |
r2. r4. r4 e'8 |
b'4.~ b'8 e'4 r4 c''4. r8 |
\break
R1. |
R1. |
R1. |
R1. |
\break
\bar "||"
\mark \markup \sans \fontsize #-1 \bold "G   Chorus"
R1. |
R1. |
R1. |
R1. |
\break
R1. |
R1. |
R1. |
R1. |
\break
\bar "||"
\mark \markup \sans \fontsize #-1 \bold "H   Chorus II"
R1. |
R1. |
R1. |
R1. |
\break
R1. |
R1. |
R1. |
R1. |
\break
\bar "||"
\mark \markup \sans \fontsize #-1 \bold "J   Break"
r2. ^\markup \small \italic "lead" c''2. |
c''4.~ c''8 r4 c''4. b'8 a'4 |
<e' b'>2. <g' c'' e''>2. |
c''4 b'8~ b'4. c''4 b'4 g'4 |
\break
c''4.~ c''8 c''4~ c''4 c''8~ c''4. |
f''4. r4. c''4 b'4 a'4 |
c''4.~ c''8 c''4 c''8 e''4~ e''4. |
<d'' g''>4 b'4 c''4 b'4 <g' b'>4 b'4 |
\break
\bar "||"
\mark \markup \sans \fontsize #-1 \bold "K   Coda"
c''4.~ c''8 r4 r2. |
R1. |
R1. |
R1. |
\break
R1. |
R1. |
R1. |
R1. |
\break
R1. |
R1. |
R1. |
R1. |
\break
R1. |
R1. |
\bar "|." }
\new Staff
\with { instrumentName = \markup \sans \bold "Gtr. II" shortInstrumentName = \markup \sans "Gtr. II" }
{
\clef "treble_8" \time 12/8
\key a \minor
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
<a,~ e~ a~>1. |
<a, e a>1. |
<e,~ b,~ e~ b~>1. |
<e, b, e b>1. |
<d~ a~ d'~>1. |
<d a d'>1. |
<c g c'>1. |
<e, b, e b>1. |
<a, e a>4 <a, e>8 <a, e a>4 <a, e>8 <a, e a>4 <a, e>8 <a, e a>4 <a, e>8 |
<a, e a>4 <a, e>8 <a, e a>4 <a, e>8 <a, e a>4 <a, e a>4. <a, e>8 |
<e,~ b,~ e~ b~>4. <e, b, e b>4 <e, b, e b>4. <e, b,>8 <e, b, e b>4 <e, b,>8 |
<e, b, e b>4 <e, b,>8 <e, b, e b>4 <e, b,>8 <e, b, e b>4 <e, b,>8 <e, b, e b>4. |
<d a d'>4 <d a d'>4. <d a>8 <d a d'>4 <d a>8 <d a d'>4 <d a>8 |
<d a d'>4 <d a>8 <d a d'>4 <d a>8 <d a d'>4 <d a d'>4. <d a>8 |
<c g c'>4 <c g>8 <c g c'>4. <c g c'>4 <c g c'>4. <c g>8 |
<c g c'>4 <e, b,>8 <e,~ b,~ e~ b~>4. <e, b, e b>4 <e, b,>8 <e, b, e b>4 <e, b,>8 |
<a,~ e~ a~>4. <a, e a>4 <a, e a>4. <a, e>8 <a, e a>4. |
<a, e a>4 <a, e>8 <a, e a>4. <a, e a>4 <a, e>8 <a, e a>4 <a, e>8 |
<e, b, e b>4 <e, b,>8 <e, b, e b>4 <e, b,>8 <e, b, e b>4 <e, b,>8 <e, b, e b>4 <e, b,>8 |
<e, b, e b>4 <e,~ b,~ e~ b~>8 <e, b, e b>4. <e, b, e b>4 <e, b,>8 <e, b, e b>4 <e, b,>8 |
<d a d'>4 <d a>8 <d a d'>4 <d a d'>4. <d a>8 <d a d'>4 <d a>8 |
<d a d'>4. <d a d'>4. <d a d'>4 <d a>8 <d a d'>4. |
<c g c'>4. <c g c'>4 <c g c'>4. <c g>8 <c g c'>4. |
<c g c'>4 <e,~ b,~ e~ b~>8 <e,~ b,~ e~ b~>4. <e, b, e b>2. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
r2. <a e'>2. |
<d' f'>4 <d'~ e'~ a'~>8 <d' e' a'>4. <d'~ e'~>4. <d' e'>8 <d' e'>4 |
<d' e' a'>4 <a~ e'~>8 <a e'>4. <d' e'>4 <a c' e'>4 <a e'>4 |
<c'~ e'~ g'~>4. <c' e' g'>8 <e' g'>4 <c' e' g'>4 <c'~ g'~>8 <c' g'>4. |
R1. |
<a,~ e~ a~>2. <a, e a>4 <b, fis>4 <c g>4 |
<a, e a>4. <a, e>4 <a,~ e~>8 <a, e>2. |
<e,~ b,~ e~ b~>4. <e, b, e b>8 <e, b,>4. <e, b,>4. <e, b,>4 |
<e,~ b,~ e~ b~>4. <e, b, e b>4 <e, b,>8 <e, b,>2. |
<d a d' f'>2. <d a>2. |
<d~ a~ d'~>2. <d a d'>4 <d~ a~>8 <d a>4. |
<c~ g~ c'~ e'~>4. <c g c' e'>4 <c~ g~>8 <c g>2. |
<e,~ b,~ e~ b~>2. <e, b, e b>4 <e,~ b,~>8 <e, b,>4. |
<a,~ e~ a~>4. <a, e a>4 <a,~ e~>8 <a, e>2. |
<a, e a>4. <a, e>4 <a,~ e~>8 <a, e>2. |
<e, b, e b>4. <e, b,>4 <e, b,>4. <e,~ b,~>8 <e, b,>4. |
<e, b, e b>2. <e, b,>4. <e, b,>4 <e, b,>8 |
<d~ a~ d'~>2. <d~ a~ d'~>4. <d a d'>4 <d a>8 |
<d~ a~ d'~>4. <d a d'>4 <d~ a~>8 <d a>2. |
<c~ g~ c'~ e'~>4. <c g c' e'>8 <c~ g~>4 <c~ g~>4. <c g>8 <c g>4 |
<e,~ b,~ e~ b~>2. <e, b, e b>4. <e, b,>4. |
<e b>8 <a, e a>8 <a, e a>4 <a, e a>4 <a c' e'>2. |
<a, a c'>4 <a, e a>8 <a, e a>4. <c g c'>4 b4 a4 |
<e, b, e b>4 <b, e b>4 <e, b, e b>4. r4 r4. |
<f f'>4 <e~ b~>8 <e b>4. c'4 b4 <g d'>4 |
<d' f'>4 <a d'>4 <a d' f'>4 <a d'>4 <a~ d'~ f'~>8 <a~ d'~ f'~>4. |
<a d' f'>2. r2. |
<g c'>4 <g c'>4 <g c'>4 c'4 <g c'>4 g4 |
r4. r8 c'4 <b e'>4 b4 <b d'>4 |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
\bar "|." }
\new Staff
\with { instrumentName = \markup \sans \bold "Gtr. III" shortInstrumentName = \markup \sans "Gtr. III" }
{
\clef "treble_8" \time 12/8
\key a \minor
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
<a, e>2. <a,~ e~>4. <a, e>8 r4 |
<a, e>4 <a, e>4 <a, e>4 <c~ g~>4. <c g>8 r4 |
<e, b,>4 <e, b,>4 <e, b,>4 <e, b,>2. |
<e,~ b,~>4. <e, b,>8 r4 <c g>4 <b, fis>4 <g, d>4 |
<d a>4 <d a>4 <d a>4 r4 <d~ a~>8 <d a>4. |
<d a>4 <d a>4 <d a>4 r2. |
<c g>4 <c g>4 <c g>4 <c g>4 <c g>4 <c g>4 |
<e, b,>4 <e, b,>4 <e, b,>4 <e, b,>4 <d a>4 <b, fis>4 |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
\bar "|." }
\new Staff
\with { instrumentName = \markup \sans \bold "Bass" shortInstrumentName = \markup \sans "Bass" }
{
\clef "bass_8" \time 12/8
\key a \minor
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
a,,,1.~ |
a,,,1. |
e,,1.~ |
e,,1. |
d,,1.~ |
d,,1. |
c,,1. |
e,,1. |
a,,,4.~ a,,,4 a,,4 a,,4~ a,,4. |
a,,4. a,,4.~ a,,2. |
e,,2.~ e,,4. e,,4.~ |
e,,2. e,,4. e,,4. |
d,,1. |
d,,4. d,,4.~ d,,2. |
c,,4 c,,4. c,,8~ c,,4. c,,4. |
e,,2. e,,4. e,,4. |
a,,4. a,,,4.~ a,,,4 a,,,8~ a,,,4. |
a,,4. a,,,4.~ a,,,8 a,,8 a,,8~ a,,4. |
e,,2. e,,2. |
e,,4 e,,8 e,,4 e,,8~ e,,2. |
d,,1.~ |
d,,4. d,,4.~ d,,4. d,,4. |
c,,4 c,,4. c,,8~ c,,2. |
e,,4.~ e,,4 e,,4. e,,8~ e,,4. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
r8 a,,4~ a,,4.~ a,,2.~ |
a,,1.~ |
a,,1.~ |
a,,2.~ a,,4.~ a,,8 r4 |
d,,1.~ |
d,,1. |
c,1. |
R1. |
a,,2.~ a,,4 r8 r4. |
a,,2. a,,2. |
e,,2.~ e,,4.~ e,,8 r4 |
e,,1. |
d,,1. |
d,,1. |
c,,1. |
e,,1. |
a,,2. r2. |
a,,2. a,,2. |
e,,2.~ e,,4. r4. |
e,,1. |
d,,1. |
d,,4 d,,8~ d,,4.~ d,,2. |
c,,1. |
e,,1. |
a,,4 r8 r4 a,,8 a,4. r4. |
a,,4.~ a,,4 a,,8 c4 b,,4 a,,4 |
e,,4 e,,4 e,,4 r2. |
e,4 b,,8 e,8 b,,4 c4 b,4 g,4 |
d,,4 d,,4 d,,4 r4 d,8~ d,4. |
d,,4 d,,4 d,,4 r2. |
c,,4 c,,4 c,,4 c,4 c,,4 c,,4 |
r2. e,,4 d,,4. b,,8 |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
\bar "|." }
\new DrumStaff
\with { instrumentName = \markup \sans \bold "Kit" shortInstrumentName = \markup \sans "Kit" }
\drummode {
\clef "percussion" \time 12/8
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
<bd cymca>4. r4. r2. |
R1. |
<bd cymcb>4. r4. r2. |
R1. |
<bd cymca>4. r4. r2. |
R1. |
<bd cymcb>4. r4. r2. |
<bd cymca>4 tommh16 tommh16 tommh16 tommh16 tomml8 tomml8 tomml16 tomml16 tomml16 tomml16 tomml16 toml16 toml16 toml16 toml16 toml16 toml16 tomfh16 |
<bd cymca>4 bd8 bd4 bd8 <sn hho>4 bd8 bd4 bd8 |
<bd hho>4 bd8 bd4 bd8 <sn hho>4 bd8 bd4 bd8 |
<bd hho>4 bd8 bd4 bd8 <sn hho>4 bd8 bd4 bd8 |
<bd hho>4 bd8 bd4 bd8 <sn hho>4 bd8 bd8 sn8 bd8 |
<bd cymca>4 bd8 bd4 bd8 <sn hho>4 bd8 bd8 hh8 bd8 |
<bd hho>4 bd8 bd4 bd8 <sn hho>4 bd8 bd8 hh8 bd8 |
<bd cymca>4 bd8 bd8 hh8 bd8 <sn hho>4 bd8 bd4 bd8 |
<bd hho>4 bd8 bd4 bd8 <sn hho>8 bd8 hh16 tommh16 bd16 bd16 toml16 toml16 toml16 tomfh16 |
<bd cymcb>4 bd8 bd8 hh8 bd8 <sn hho>4 bd8 bd8 hh8 bd8 |
<bd hho>4 bd8 bd8 hh8 bd8 <sn hho>4 bd8 bd4 bd8 |
<bd cymcb>4 bd8 bd4 bd8 <sn hho>4 bd8 bd4 bd8 |
<bd hho>4 bd8 bd4 bd8 <sn hho>4 bd8 bd8 sn8 bd8 |
<bd hho>4 bd8 bd4 bd8 <sn hho>4 bd8 bd8 hh8 bd8 |
<bd hho>4 bd8 bd4 bd8 <sn hho>4 bd8 bd8 sn8 bd8 |
<bd cymcb>4 bd8 bd4 bd8 <sn hho>4 bd8 bd8 hh8 bd16 bd16 |
sn4 sn8 r8 sn4 sn4 tomfh8 tomfh8 hho8 tomfh8 |
<bd cymcb>4. r4. r2. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
bd4 ss8 ss8 ss8 ss8 hc4 ss8 ss8 ss8 ss8 |
bd4 ss8 ss8 ss8 ss8 hc4. ss4 ss8 |
bd4. r4. hc4 ss8 r4. |
bd4. r4. bd8 tomfh8 toml8 tomfh8 tomfh8 tomfh8 |
<bd cymca>4. r4. sn4 hh8 r4. |
<bd hh>4 hh8 r8 hh4 sn4 hh8 r8 hh4 |
<bd hh>4 hh8 r8 hh4 sn4 hh8 r8 hh4 |
<bd hh>4. r4. r2. |
<bd cymca>4. r4. <sn hho>4. r4. |
<bd hho>4. r4. <sn hho>4. r4. |
<bd hho>4. r4. <sn hho>4. r4. |
<bd hho>4. r4. <sn cymcb>4. r8 sn4 |
<bd cymcb>4. r4. <sn hho>4. r4. |
<bd hho>4. r8 hh4 <sn hho>4. r4. |
<bd hho>4. r8 hh4 <sn hho>4. r4. |
<bd hho>4. r4. <sn hho>4. r4. |
<bd cymca>4. r4. <sn hho>4. r4. |
<bd hho>4. r4. <sn hho>4. r8 hh4 |
<bd hho>4. r8 hh4 <sn hho>4. r8 hh4 |
<bd hho>4. r8 hh4 <sn cymcb>4. r8 sn4 |
<bd cymcb>4. r4. <sn hho>4. r4. |
<bd hho>4. r4. <sn hho>4. r4. |
<bd hho>4. r4. <sn hho>4. r8 hh4 |
<bd hho>4. r4. <sn hho>4. r4. |
<bd toml cymca>4 tomfh8 r8 tomfl4 <sn cymcb>4. r4. |
tomfh4 tomfh8 tomfh8 tomfh4 <bd cymca>4. r4. |
<bd cymca>4 bd8 r8 bd4 <sn cymcb>4. r4. |
<sn cymca>8 sn8 sn8 sn8 tomfh8 bd16 bd16 <sn cymcb>8 bd8 bd8 sn8 bd4 |
<bd cymca>4 bd8 r8 bd4 <sn cymcb>4 ss8 r4. |
<bd cymca>4 bd8 r8 bd4 <sn cymcb>4. r4. |
<bd cymca>4 bd8 r8 bd4 <sn cymcb>4 bd8 r8 bd4 |
<bd cymca>4 bd8 r8 bd8 bd16 bd16 <sn cymcb>8 bd8 tomfh8 tomfh8 tomfh8 tomfh8 |
<bd cymca>4. r4. r2. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
\bar "|." }
\new Staff
\with { instrumentName = \markup \sans \bold "Keys" shortInstrumentName = \markup \sans "Keys" }
{
\clef "treble" \time 12/8
\key a \minor
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
e'''4 d'''4 b''4 e'''4 b''4 g''4 |
a''2. r2. |
r2. r4 e''4 r4 |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
\bar "|." }
\new Staff
\with { instrumentName = \markup \sans \bold "Pad" shortInstrumentName = \markup \sans "Pad" }
{
\clef "treble" \time 12/8
\key a \minor
r8 a'4~ <e'~ a'~>4 <b~ e'~ a'~>4 <b~ e'~ a'~ c''~>4 <b~ e'~ a'~ c''~>4. |
<b~ e'~ a'~ c''~>2. <b~ e'~ a'~ c''~>4. <b~ e'~ a'~ c''>8 <b~ e'~ a'>4 |
<b~ e'~ g'~>2. <b~ e'~ g'~>4 <b~ e'~ g'~ b'~>8 <b~ e'~ g'~ b'~>4. |
<b~ e'~ g'~ b'~>4. <b~ e'~ g'~ b'>4 <b e'~ g'~>4. <e' g'>4 r4 |
f'8~ <d'~ f'~>4 <c'~ d'~ f'~>4. <c'~ d'~ f'~ a'~>2. |
<c'~ d'~ f'~ a'>8 <c'~ d'~ f'~>4 <c'~ d'~ f'~>4. <c'~ d'~ f'~>4. <c'~ d' f'~>8 <c'~ f'>8 c'8~ |
<c'~ e'~>4. <c'~ e'~>8 <b~ c'~ e'~>4 <b~ c'~ e'~>4. <b~ c' e'~>8 <b~ e'~>4 |
<b~ e'~ c''~>4. <b~ e'~ c''~>8 <b~ e'~ g'~ c''>8 <b~ e'~ g'~>8 <b~ e'~ g'~>4. <b~ e' g'>8 b8 r8 |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
\bar "|." }
\new Staff
\with { instrumentName = \markup \sans \bold "Str. I" shortInstrumentName = \markup \sans "Str. I" }
{
\clef "treble" \time 12/8
\key a \minor
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
r2. c''4. e'4.~ |
e'4.~ e'4 r8 c''4. b'4.~ |
<e'~ b'~>8 <e'~ g' b'>4. e'4.~ <e'~ fis'~>4 <e'~ fis'~>4. |
<e'~ fis'~>4. <e'~ fis'~>8 <e'~ fis'~ g'~>4 <e'~ fis'~ g'~>4. <e'~ fis' g'~>8 <e' g'>8 r8 |
f'2.~ f'4~ <f'~ a'~>8 <f'~ a'~>4. |
<f'~ a'~>4 <d'~ f'~ a'~>8 <d'~ f'~ a'~>4. <d'~ f'~ a'~>4. <d'~ f'~ a'>4 <d' f'>8 |
r4 <e'~ g'~>8 <e'~ g'~>4. <e'~ g'>4. e'4 b'8~ |
b'4~ <fis'~ b'~>8 <fis'~ b'~>4. <fis'~ b'>4. fis'8 r4 |
r8 e'4~ e'4.~ e'4.~ e'8~ <e' b'~>8 b'8~ |
b'4~ <e'~ b'~>8 <e'~ b'~>4. <e'~ b'~ c''>4 <e' b'~>4. b'8 |
e'8~ <e'~ b'~>4 <e'~ b'~>4. <e'~ b'~ fis''~>2. |
<e'~ b'~ fis''~>2. <e'~ b'~ fis''>8 <e'~ b'~>4 <e' b'>4. |
r8 <d'~ f'~ a'~>4 <d'~ f'~ a'~>4. <d'~ f'~ a'~>4. <d'~ f'~ a'~>4 <d'~ f'~ a'~ c''>8 |
<d'~ f'~ a'~>2. <d'~ f'~ a'~>4. <d' f'~ a'>4 <f' c''~>8 |
<c'~ e'~ c''~>4. <c'~ e'~ c''~>8 <c'~ e'~ b'~ c''>8 <c'~ e'~ b'>8 <c'~ e'~>8 <c'~ e'~ g'~>4 <c' e' g'>4 r8 |
<e'~ b'~>2. <e'~ b'~>4 <e'~ fis' b'~>4 <e' b'>8 r8 |
e'4.~ e'8 r4 r4. r8 b'4~ |
b'4. r4. r2. |
r2. r8 b'4.~ <e'~ b'~>4 |
<e'~ b'~>2. <e'~ g' b'~>4. <e' b'>4. |
<f'~ a'~>4 <f'~ a'~ c''~>8 <f'~ a'~ c''~>4. <f'~ a'~ c''~>4 <f'~ a'~ c''~ d''~>4. <d'~ f'~ a'~ c''~ d''~>8 |
<d' f'~ a'~ c'' d''~>2. <f'~ a'~ d''~>4. <f'~ a'~ d''>8 <f' a'~ c''~>8 <a' c''~>8 |
c''4~ <g' c''>4 r4 <c'~ g'~>4. <c' g' b'~>4 b'8~ |
<e'~ b'~>4 <e' b' b''~>8 b''8 r4 r2. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
r2. r4. r4 <e''~ b''~>8 |
<e''~ b''~>4 <e'~ e''~ b''~>4 <e'~ a'~ e'' b''~>8 <e'~ a'~ b''~>4 <e'~ a'~ d''~ b''~>8 <d'~ e' a'~ d''~ b''>8 <d' a'~ d''~>8 <a'~ d''~>8 <e'~ a'~ c''~ d''~>8 |
<e'~ a'~ c''~ d''>8 <e'~ a'~ c''~>4 <e'~ a'~ c''~>4. <e'~ a'~ c''>4. <e' a'>4. |
r8 b'4~ b'4 r8 r2. |
R1. |
R1. |
R1. |
R1. |
R1. |
r2. <e''~ a''~ c'''~>4. <e''~ a'' c'''>4 e''8 |
r2. r8 <g''~ c'''>4 g''4 r8 |
e''8~ <b'~ e''>4. b'4~ <b' c''~ g''~ c'''~>4 <c''~ g''~ c'''~>8 <c''~ g''~ c'''~>4. |
<c'' g'' c'''>4 <b' fis''~>4. fis''8 <g''~ c'''~>4 <g''~ b''~ c'''>8 <g''~ b''>4 g''8~ |
<f''~ g''~>8 <f''~ g'' a''~>8 <c''~ f''~ a''~>8 <c''~ f'' a''>4. <c'' d''~ g''~>8 <d'' g''~>8 <f''~ g'' a''~ c'''~>4 <f''~ a''~ c'''~>4 |
<f'' a''~ c'''~>2. <a'' c'''~>8 c'''8~ <b'' c'''~>4 <a''~ c'''>4 |
<g''~ a''~ c'''~>8 <c''~ g''~ a'' c'''~>8 <c''~ g''~ c'''~>8 <c'' g''~ c'''~>4. <g''~ c'''~>8 <e''~ g''~ c'''~>4. <e'' g''~ a''~ c'''~>4 |
<g''~ a'' c'''>8 <d'' g''~>8 <g'' b''>4 c''4 b''8~ <fis''~ b''~>4 <fis''~ b''>4 fis''8 |
r8 c'''4 r4. r2. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
\bar "|." }
\new Staff
\with { instrumentName = \markup \sans \bold "Str. II" shortInstrumentName = \markup \sans "Str. II" }
{
\clef "bass" \time 12/8
\key a \minor
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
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
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
r2. r4. r8 e4~ |
e2.~ e8 r4 r4. |
r4. r8 a4. r4 r4. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
\bar "|." }
\new Staff
\with { instrumentName = \markup \sans \bold "Low" shortInstrumentName = \markup \sans "Low" }
{
\clef "bass" \time 12/8
\key a \minor
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
a,1.~ |
<e,~ a,~>4 <a,,~ e,~ a,~>8 <a,,~ e,~ a,~>4. <a,,~ e,~ a,~>4. <a,,~ e, a,~>8 <a,,~ a,~>4 |
<a,,~ a,~>1. |
<a,, a,>1. |
d,1.~ |
d,1. |
c,1. |
e,1.~ |
e,8 r4 r4. r2. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
\bar "|." }
\new Staff
\with { instrumentName = \markup \sans \bold "Coda I" shortInstrumentName = \markup \sans "Coda I" }
{
\clef "treble" \time 12/8
\key a \minor
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
d'4.~ d'8 r4 r2. |
r4. c''4. r2. |
R1. |
r4. r8 c''4~ c''4.~ c''8 r4 |
r2. r8 f''4 r4. |
R1. |
r2. r4. r4 b''8~ |
b''4.~ b''8 r4 r2. |
r4 <a''~ e'''~>8 <a''~ e'''~>4. <a''~ e'''~>2. |
<a''~ e'''~>4. <a''~ e'''>8 a''4~ a''2. |
R1. |
R1. |
R1. |
\bar "|." }
\new Staff
\with { instrumentName = \markup \sans \bold "Coda II" shortInstrumentName = \markup \sans "Coda II" }
{
\clef "bass" \time 12/8
\key a \minor
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
R1. |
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
R1. |
\bar "|." }
>>
}
