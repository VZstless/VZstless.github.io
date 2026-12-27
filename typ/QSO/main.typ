#import "@preview/typst-apollo:0.1.0": pages
#import "@preview/shiroa:0.2.3": get-page-width
#import "@preview/shiroa:0.2.3": *
#import pages: *

#show: project.with(
  title: "QSO Log",
)

#set par(justify: true)

#let headers = (
  [*UTC(YYYY-MM-DD-HH-MM-SS)*],
  [*CALLSIGN*],
  [*FREQ / BAND*],
  [*MODE*],
  [*RST*],
  [*QTH*],
  [*RIG*],
  [*ANTENNA*],
)

#let records = (
  (
    utc: [2026-12-26-07-00-00],
    callsign: [BI9CWR],
    freq: [145.1000MHz / 16kHz],
    mode: [FM],
    rst: [59],
    qth: [Anshun Rd. CAVE BAR, Changning District, Shanghai],
    rig: [Baofeng UV5RH],
    antenna: [DIAMOND 770],
  ),
)

#let labels = (
  [*UTC*],
  [*CALLSIGN*],
  [*FREQ / BAND*],
  [*MODE*],
  [*RST*],
  [*QTH*],
  [*RIG*],
  [*ANTENNA*],
)

#if get-page-width() >= 674pt {
  show table: set text(size: 0.72em)
  show table: set par(justify: false)

  table(
    columns: (auto,) * 8,
    inset: (x: 3pt, y: 6pt),
    align: horizon,
    table.header(..headers),
    ..records.map(r => (
      r.utc, r.callsign, r.freq, r.mode, r.rst, r.qth, r.rig, r.antenna,
    )).flatten(),
  )
} else {
  // Narrow screens: stack each field on its own line instead of squeezing
  // eight columns into the available width.
  for r in records {
    block(width: 100%, inset: (x: 6pt, y: 5pt), stroke: 0.5pt + main-color, radius: 2pt)[
      #set text(size: 0.9em)
      #set par(justify: false)
      #grid(
        columns: (auto, 1fr),
        row-gutter: 3pt,
        column-gutter: 8pt,
        ..labels.zip((r.utc, r.callsign, r.freq, r.mode, r.rst, r.qth, r.rig, r.antenna)).flatten(),
      )
    ]
  }
}
