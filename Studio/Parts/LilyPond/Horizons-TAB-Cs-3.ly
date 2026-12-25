\version "2.24.4"
#(set-global-staff-size 21)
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
    \with-color #ink \sans \bold "HORIZONS  /  III    /    Low guitar double"
    \with-color #sea \sans \bold "C♯ standard"
  }
  evenHeaderMarkup = \oddHeaderMarkup
  oddFooterMarkup = \markup \fill-line {
    \with-color #sea \sans \small "VOVA ZAKHAROV"
    \with-color #sea \sans \bold "Low double"
    \with-color #ink \sans \bold \fromproperty #'page:page-number-string
  }
  evenFooterMarkup = \oddFooterMarkup
  bookTitleMarkup = \markup \column {
    \fill-line {
      \with-color #ink \fontsize #6 \bold "Horizons"
      \with-color #sea \sans \bold \fontsize #1 "III    /    Low guitar double"
    }
    \vspace #0.55
    \with-color #sea \draw-hline
    \vspace #0.55
    \fill-line {
      \with-color #ink \sans \bold "A minor   /   C♯ standard"
      \with-color #ink \sans "Low to high     C♯  F♯  B  E  G♯  C♯"
    }
    \vspace #0.4
    \sans \small "Enter with the tom at 2:05.26. Release each fifth before the next downstroke."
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
\set Score.currentBarNumber = #65
\tempo 4. = 123
\mark \markup \sans \small \bold "J   Break    2:05"
<a,\5 e\4>2. <a,\5~ e\4~>4. <a,\5 e\4>8 r4 |
<a,\5 e\4>4 <a,\5~ e\4~>8 <a,\5 e\4>8 <a,\5 e\4>4 <c\5~ g\4~>4. <c\5 g\4>8 r4 |
\break
<e,\6 b,\5>4 <e,\6~ b,\5~>8 <e,\6 b,\5>8 <e,\6 b,\5>4 <e,\6 b,\5>2. |
<e,\6~ b,\5~>4. <e,\6 b,\5>8 r4 <c\5 g\4>4 <b,\5~ fis\4~>8 <b,\5 fis\4>8 <g,\6 d\5>4 |
\break
<d\5 a\4>4 <d\5~ a\4~>8 <d\5 a\4>8 <d\5 a\4>4 r4 <d\5~ a\4~>8 <d\5 a\4>4. |
<d\5 a\4>4 <d\5~ a\4~>8 <d\5 a\4>8 <d\5 a\4>4 r2. |
\break
<c\5 g\4>4 <c\5~ g\4~>8 <c\5 g\4>8 <c\5 g\4>4 <c\5 g\4>4 <c\5~ g\4~>8 <c\5 g\4>8 <c\5 g\4>4 |
<e,\6 b,\5>4 <e,\6~ b,\5~>8 <e,\6 b,\5>8 <e,\6 b,\5>4 <e,\6 b,\5>4 <d\5~ a\4~>8 <d\5 a\4>8 <b,\5 fis\4>4 |
\bar "|." }
\score {
\new TabStaff \with {
stringTunings = \stringTuning <cis, fis, b, e gis cis'>
} { \tabFullNotation \music }
}
