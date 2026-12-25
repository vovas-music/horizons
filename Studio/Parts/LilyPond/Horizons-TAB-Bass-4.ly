\version "2.24.4"
#(set-global-staff-size 17)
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
    \with-color #ink \sans \bold "HORIZONS  /  Bass    /    Five strings"
    \with-color #sea \sans \bold "Drop A"
  }
  evenHeaderMarkup = \oddHeaderMarkup
  oddFooterMarkup = \markup \fill-line {
    \with-color #sea \sans \small "VOVA ZAKHAROV"
    \with-color #sea \sans \bold "Bass"
    \with-color #ink \sans \bold \fromproperty #'page:page-number-string
  }
  evenFooterMarkup = \oddFooterMarkup
  bookTitleMarkup = \markup \column {
    \fill-line {
      \with-color #ink \fontsize #6 \bold "Horizons"
      \with-color #sea \sans \bold \fontsize #1 "Bass    /    Five strings"
    }
    \vspace #0.55
    \with-color #sea \draw-hline
    \vspace #0.55
    \fill-line {
      \with-color #ink \sans \bold "A minor   /   Drop A"
      \with-color #ink \sans "Low to high     A  E  A  D  G"
    }
    \vspace #0.4
    \sans \small "Lower the B string to A. The open fifth string is A0, an octave below the third string."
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
  \context {
    \TabStaff
    \override StaffSymbol.color = #(rgb-color 0.52 0.59 0.60)
    \override TabNoteHead.color = #ink
    \override TabNoteHead.font-size = #0
    \override Clef.color = #sea
    \override BarLine.color = #ink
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
a,,,1.\5~ |
a,,,1.\5 |
e,,1.\4~ |
e,,1.\4 |
d,,1.\5~ |
d,,1.\5 |
c,,1.\5 |
e,,1.\4 |
\break
\bar "||"
\mark \markup \sans \small \bold "C   Riff    0:31"
a,,,4.\5~ a,,,4\5 a,,8\3~ a,,8\3 a,,4\3~ a,,4.\3 |
a,,4.\3 a,,4.\3~ a,,2.\3 |
e,,2.\4~ e,,4.\4 e,,4.\4~ |
e,,2.\4 e,,4.\4 e,,4.\4 |
\break
d,,1.\5 |
d,,4.\5 d,,4.\5~ d,,2.\5 |
c,,4\5 c,,8\5~ c,,4\5 c,,8\5~ c,,4.\5 c,,4.\5 |
e,,2.\4 e,,4.\4 e,,4.\4 |
\break
\bar "||"
\mark \markup \sans \small \bold "D   Repeat    0:47"
a,,4.\3 a,,,4.\5~ a,,,4\5 a,,,8\5~ a,,,4.\5 |
a,,4.\3 a,,,4.\5~ a,,,8\5 a,,8\3 a,,8\3~ a,,4.\3 |
e,,2.\4 e,,2.\4 |
e,,4\4 e,,8\4 e,,4\4 e,,8\4~ e,,2.\4 |
\break
d,,1.\5~ |
d,,4.\5 d,,4.\5~ d,,4.\5 d,,4.\5 |
c,,4\5 c,,8\5~ c,,4\5 c,,8\5~ c,,2.\5 |
e,,4.\4~ e,,4\4 e,,8\4~ e,,4\4 e,,8\4~ e,,4.\4 |
\break
\bar "||"
\mark \markup \sans \small \bold "E   Drop    1:03"
R1.*8 |
\bar "||"
\mark \markup \sans \small \bold "F   Build    1:18"
r8 a,,4\3~ a,,4.\3~ a,,2.\3~ |
a,,1.\3~ |
a,,1.\3~ |
a,,2.\3~ a,,4.\3~ a,,8\3 r4 |
\break
d,,1.\5~ |
d,,1.\5 |
c,1.\3 |
R1.*1 |
\pageBreak
\bar "||"
\mark \markup \sans \small \bold "G   Chorus    1:34"
a,,2.\3~ a,,4\3 r8 r4. |
a,,2.\3 a,,2.\3 |
e,,2.\4~ e,,4.\4~ e,,8\4 r4 |
e,,1.\4 |
\break
d,,1.\5 |
d,,1.\5 |
c,,1.\5 |
e,,1.\4 |
\break
\bar "||"
\mark \markup \sans \small \bold "H   Chorus II    1:50"
a,,2.\3 r2. |
a,,2.\3 a,,2.\3 |
e,,2.\4~ e,,4.\4 r4. |
e,,1.\4 |
\break
d,,1.\5 |
d,,4\5 d,,8\5~ d,,4.\5~ d,,2.\5 |
c,,1.\5 |
e,,1.\4 |
\break
\bar "||"
\mark \markup \sans \small \bold "J   Break    2:05"
a,,4\3 r8 r4 a,,8\3 a,4.\1 r4. |
a,,4.\3~ a,,4\3 a,,8\3 c4\1 b,,8\3~ b,,8\3 a,,4\3 |
\break
e,,4\4 e,,8\4~ e,,8\4 e,,4\4 r2. |
e,4\2 b,,8\3 e,8\2 b,,4\3 c4\1 b,8\1~ b,8\1 g,4\1 |
\break
d,,4\5 d,,8\5~ d,,8\5 d,,4\5 r4 d,8\2~ d,4.\2 |
d,,4\5 d,,8\5~ d,,8\5 d,,4\5 r2. |
\break
c,,4\5 c,,8\5~ c,,8\5 c,,4\5 c,4\3 c,,8\5~ c,,8\5 c,,4\5 |
r2. e,,4\4 d,,8\5~ d,,4\5 b,,8\3 |
\bar "||"
\mark \markup \sans \small \bold "K   Coda    2:21"
R1.*14 |
\bar "|." }
\score {
\new TabStaff \with {
stringTunings = \stringTuning <a,,, e,, a,, d, g,>
} { \tabFullNotation \music }
}
