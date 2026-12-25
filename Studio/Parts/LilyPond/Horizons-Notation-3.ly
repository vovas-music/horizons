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
    \with-color #sea \sans \bold "Standard notation"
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
      \with-color #ink \sans \bold "A minor   /   Standard notation"
      \with-color #ink \sans "Sounds one octave lower"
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

}

music = {
\time 12/8 \set Score.skipBars = ##t
\set Score.currentBarNumber = #65
\tempo 4. = 123
\mark \markup \sans \small \bold "J   Break    2:05"
<a, e>2. <a,~ e~>4. <a, e>8 r4 |
<a, e>4 <a,~ e~>8 <a, e>8 <a, e>4 <c~ g~>4. <c g>8 r4 |
\break
<e, b,>4 <e,~ b,~>8 <e, b,>8 <e, b,>4 <e, b,>2. |
<e,~ b,~>4. <e, b,>8 r4 <c g>4 <b,~ fis~>8 <b, fis>8 <g, d>4 |
\break
<d a>4 <d~ a~>8 <d a>8 <d a>4 r4 <d~ a~>8 <d a>4. |
<d a>4 <d~ a~>8 <d a>8 <d a>4 r2. |
\break
<c g>4 <c~ g~>8 <c g>8 <c g>4 <c g>4 <c~ g~>8 <c g>8 <c g>4 |
<e, b,>4 <e,~ b,~>8 <e, b,>8 <e, b,>4 <e, b,>4 <d~ a~>8 <d a>8 <b, fis>4 |
\bar "|." }
\score {
\new Staff { \clef "treble_8" \key a \minor \music }
}
