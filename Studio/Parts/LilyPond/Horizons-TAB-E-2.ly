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
    \with-color #ink \sans \bold "HORIZONS  /  II    /    Rhythm guitar"
    \with-color #sea \sans \bold "E standard"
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
      \with-color #ink \sans \bold "A minor   /   E standard"
      \with-color #ink \sans "Low to high     E  A  D  G  B  E"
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
<a,\5~ e\4~ a\3~>1. |
<a,\5 e\4 a\3>1. |
<e,\6~ b,\5~ e\4~ b\3~>1. |
<e,\6 b,\5 e\4 b\3>1. |
<d\5~ a\4~ d'\3~>1. |
<d\5 a\4 d'\3>1. |
<c\5 g\4 c'\3>1. |
<e,\6 b,\5 e\4 b\3>1. |
\break
\bar "||"
\mark \markup \sans \small \bold "C   Riff    0:31"
<a,\5 e\4 a\3>4 <a,\5 e\4>8 <a,\5 e\4 a\3>4 <a,\5 e\4>8 <a,\5 e\4 a\3>4 <a,\5 e\4>8 <a,\5 e\4 a\3>4 <a,\5 e\4>8 |
<a,\5 e\4 a\3>4 <a,\5 e\4>8 <a,\5 e\4 a\3>4 <a,\5 e\4>8 <a,\5 e\4 a\3>4 <a,\5~ e\4~ a\3~>8 <a,\5 e\4 a\3>4 <a,\5 e\4>8 |
<e,\6~ b,\5~ e\4~ b\3~>4. <e,\6 b,\5 e\4 b\3>4 <e,\6~ b,\5~ e\4~ b\3~>8 <e,\6 b,\5 e\4 b\3>4 <e,\6 b,\5>8 <e,\6 b,\5 e\4 b\3>4 <e,\6 b,\5>8 |
<e,\6 b,\5 e\4 b\3>4 <e,\6 b,\5>8 <e,\6 b,\5 e\4 b\3>4 <e,\6 b,\5>8 <e,\6 b,\5 e\4 b\3>4 <e,\6 b,\5>8 <e,\6 b,\5 e\4 b\3>4. |
\break
<d\5 a\4 d'\3>4 <d\5~ a\4~ d'\3~>8 <d\5 a\4 d'\3>4 <d\5 a\4>8 <d\5 a\4 d'\3>4 <d\5 a\4>8 <d\5 a\4 d'\3>4 <d\5 a\4>8 |
<d\5 a\4 d'\3>4 <d\5 a\4>8 <d\5 a\4 d'\3>4 <d\5 a\4>8 <d\5 a\4 d'\3>4 <d\5~ a\4~ d'\3~>8 <d\5 a\4 d'\3>4 <d\5 a\4>8 |
<c\5 g\4 c'\3>4 <c\5 g\4>8 <c\5 g\4 c'\3>4. <c\5 g\4 c'\3>4 <c\5~ g\4~ c'\3~>8 <c\5 g\4 c'\3>4 <c\5 g\4>8 |
<c\5 g\4 c'\3>4 <e,\6 b,\5>8 <e,\6~ b,\5~ e\4~ b\3~>4. <e,\6 b,\5 e\4 b\3>4 <e,\6 b,\5>8 <e,\6 b,\5 e\4 b\3>4 <e,\6 b,\5>8 |
\break
\bar "||"
\mark \markup \sans \small \bold "D   Repeat    0:47"
<a,\5~ e\4~ a\3~>4. <a,\5 e\4 a\3>4 <a,\5~ e\4~ a\3~>8 <a,\5 e\4 a\3>4 <a,\5 e\4>8 <a,\5 e\4 a\3>4. |
<a,\5 e\4 a\3>4 <a,\5 e\4>8 <a,\5 e\4 a\3>4. <a,\5 e\4 a\3>4 <a,\5 e\4>8 <a,\5 e\4 a\3>4 <a,\5 e\4>8 |
<e,\6 b,\5 e\4 b\3>4 <e,\6 b,\5>8 <e,\6 b,\5 e\4 b\3>4 <e,\6 b,\5>8 <e,\6 b,\5 e\4 b\3>4 <e,\6 b,\5>8 <e,\6 b,\5 e\4 b\3>4 <e,\6 b,\5>8 |
<e,\6 b,\5 e\4 b\3>4 <e,\6~ b,\5~ e\4~ b\3~>8 <e,\6 b,\5 e\4 b\3>4. <e,\6 b,\5 e\4 b\3>4 <e,\6 b,\5>8 <e,\6 b,\5 e\4 b\3>4 <e,\6 b,\5>8 |
\break
<d\5 a\4 d'\3>4 <d\5 a\4>8 <d\5 a\4 d'\3>4 <d\5~ a\4~ d'\3~>8 <d\5 a\4 d'\3>4 <d\5 a\4>8 <d\5 a\4 d'\3>4 <d\5 a\4>8 |
<d\5 a\4 d'\3>4. <d\5 a\4 d'\3>4. <d\5 a\4 d'\3>4 <d\5 a\4>8 <d\5 a\4 d'\3>4. |
<c\5 g\4 c'\3>4. <c\5 g\4 c'\3>4 <c\5~ g\4~ c'\3~>8 <c\5 g\4 c'\3>4 <c\5 g\4>8 <c\5 g\4 c'\3>4. |
<c\5 g\4 c'\3>4 <e,\6~ b,\5~ e\4~ b\3~>8 <e,\6~ b,\5~ e\4~ b\3~>4. <e,\6 b,\5 e\4 b\3>2. |
\break
\bar "||"
\mark \markup \sans \small \bold "E   Drop    1:03"
R1.*8 |
\bar "||"
\mark \markup \sans \small \bold "F   Build    1:18"
R1.*3 |
r2. <a\4 e'\2>2. |
\break
<d'\3 f'\2>4 <d'\3~ e'\2~ a'\1~>8 <d'\3 e'\2 a'\1>4. <d'\3~ e'\2~>4. <d'\3 e'\2>8 <d'\3 e'\2>4 |
<d'\3 e'\2 a'\1>4 <a\4~ e'\2~>8 <a\4 e'\2>4. <d'\3 e'\2>4 <a\4~ c'\3~ e'\2~>8 <a\4 c'\3 e'\2>8 <a\4 e'\2>4 |
<c'\3~ e'\2~ g'\1~>4. <c'\3 e'\2 g'\1>8 <e'\2 g'\1>4 <c'\3 e'\2 g'\1>4 <c'\3~ g'\1~>8 <c'\3 g'\1>4. |
R1.*1 |
\pageBreak
\bar "||"
\mark \markup \sans \small \bold "G   Chorus    1:34"
<a,\5~ e\4~ a\3~>2. <a,\5 e\4 a\3>4 <b,\5~ fis\4~>8 <b,\5 fis\4>8 <c\5 g\4>4 |
<a,\5 e\4 a\3>4. <a,\5 e\4>4 <a,\5~ e\4~>8 <a,\5 e\4>2. |
<e,\6~ b,\5~ e\4~ b\3~>4. <e,\6 b,\5 e\4 b\3>8 <e,\6~ b,\5~>4 <e,\6 b,\5>8 <e,\6~ b,\5~>4 <e,\6 b,\5>8 <e,\6 b,\5>4 |
<e,\6~ b,\5~ e\4~ b\3~>4. <e,\6 b,\5 e\4 b\3>4 <e,\6 b,\5>8 <e,\6 b,\5>2. |
\break
<d\5 a\4 d'\3 f'\2>2. <d\5 a\4>2. |
<d\5~ a\4~ d'\3~>2. <d\5 a\4 d'\3>4 <d\5~ a\4~>8 <d\5 a\4>4. |
<c\5~ g\4~ c'\3~ e'\2~>4. <c\5 g\4 c'\3 e'\2>4 <c\5~ g\4~>8 <c\5 g\4>2. |
<e,\6~ b,\5~ e\4~ b\3~>2. <e,\6 b,\5 e\4 b\3>4 <e,\6~ b,\5~>8 <e,\6 b,\5>4. |
\break
\bar "||"
\mark \markup \sans \small \bold "H   Chorus II    1:50"
<a,\5~ e\4~ a\3~>4. <a,\5 e\4 a\3>4 <a,\5~ e\4~>8 <a,\5 e\4>2. |
<a,\5 e\4 a\3>4. <a,\5 e\4>4 <a,\5~ e\4~>8 <a,\5 e\4>2. |
<e,\6 b,\5 e\4 b\3>4. <e,\6 b,\5>4 <e,\6~ b,\5~>8 <e,\6 b,\5>4 <e,\6~ b,\5~>8 <e,\6 b,\5>4. |
<e,\6 b,\5 e\4 b\3>2. <e,\6 b,\5>4. <e,\6 b,\5>4 <e,\6 b,\5>8 |
\break
<d\5~ a\4~ d'\3~>2. <d\5~ a\4~ d'\3~>4. <d\5 a\4 d'\3>4 <d\5 a\4>8 |
<d\5~ a\4~ d'\3~>4. <d\5 a\4 d'\3>4 <d\5~ a\4~>8 <d\5 a\4>2. |
<c\5~ g\4~ c'\3~ e'\2~>4. <c\5 g\4 c'\3 e'\2>8 <c\5~ g\4~>4 <c\5~ g\4~>4. <c\5 g\4>8 <c\5 g\4>4 |
<e,\6~ b,\5~ e\4~ b\3~>2. <e,\6 b,\5 e\4 b\3>4. <e,\6 b,\5>4. |
\break
\bar "||"
\mark \markup \sans \small \bold "J   Break    2:05"
<e\4 b\2>8 <a,\5 e\4 a\3>8 <a,\5~ e\4~ a\3~>8 <a,\5 e\4 a\3>8 <a,\5 e\4 a\3>4 <a\3 c'\2 e'\1>2. |
<a,\5 a\3 c'\2>4 <a,\5 e\4 a\3>8 <a,\5 e\4 a\3>4. <c\5 g\4 c'\3>4 b8\2~ b8\2 a4\3 |
<e,\6 b,\5 e\4 b\3>4 <b,\5~ e\4~ b\3~>8 <b,\5 e\4 b\3>8 <e,\6~ b,\5~ e\4~ b\3~>4 <e,\6 b,\5 e\4 b\3>8 r4 r4. |
<f\4 f'\1>4 <e\4~ b\2~>8 <e\4 b\2>4. c'4\2 b8\2~ b8\2 <g\3 d'\2>4 |
\break
<d'\2 f'\1>4 <a\3~ d'\2~>8 <a\3 d'\2>8 <a\3 d'\2 f'\1>4 <a\3 d'\2>4 <a\3~ d'\2~ f'\1~>8 <a\3~ d'\2~ f'\1~>4. |
<a\3 d'\2 f'\1>2. r2. |
<g\3 c'\2>4 <g\3~ c'\2~>8 <g\3 c'\2>8 <g\3 c'\2>4 c'4\2 <g\3~ c'\2~>8 <g\3 c'\2>8 g4\3 |
r4. r8 c'4\2 <b\2 e'\1>4 b8\2~ b8\2 <b\3 d'\2>4 |
\break
\bar "||"
\mark \markup \sans \small \bold "K   Coda    2:21"
R1.*14 |
\bar "|." }
\score {
\new TabStaff \with {
stringTunings = \stringTuning <e, a, d g b e'>
} { \tabFullNotation \music }
}
