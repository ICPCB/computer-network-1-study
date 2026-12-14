// Kiểu trang chung cho tài liệu ôn Computer Network 1
#let blue = rgb("#1d4f91")
#let vn(x) = block(above: 8pt, below: 12pt, text(10.5pt, fill: blue, x))
#let key(x) = block(width: 100%, breakable: false, fill: rgb("#e6eef8"), inset: 13pt, radius: 4pt, above: 12pt, below: 14pt, { set text(12.5pt); set par(leading: 0.65em); x })
#let trap(x) = block(width: 100%, breakable: false, stroke: 1.1pt, inset: 11pt, radius: 4pt, above: 14pt, below: 16pt)[*Exam trap.* #x]
#let s(x) = text(8.5pt, weight: "regular", fill: luma(110))[ \[#x\]]
#let sec(title, slides, lbl: none) = [#heading(level: 1, [#title #h(1fr) #text(9pt, weight: "regular", fill: luma(110), slides)])#if lbl != none { label(lbl) }]
#let q(title, body, ans) = block(breakable: false, width: 100%, above: 15pt, below: 15pt)[*#title* #body
  #block(above: 8pt, inset: (left: 12pt), stroke: (left: 2pt + blue), outset: (y: 2pt), ans)]
#let tbl(..a) = block(breakable: false, above: 12pt, below: 14pt, table(stroke: (x, y) => (bottom: if y == 0 { 1pt } else { 0.5pt + luma(200) }), inset: (x: 6pt, y: 6pt), align: left + horizon, ..a))
#let seqd(rows, h: 29pt, steps: true) = {
  let xa = 70pt
  let xb = 400pt
  let H = h * rows.len() + 20pt
  block(breakable: false, width: 470pt, height: H, above: 14pt, below: 14pt, {
    place(dx: xa - 22pt, dy: 0pt, strong[Host A])
    place(dx: xb - 22pt, dy: 0pt, strong[Host B])
    place(line(start: (xa, 16pt), end: (xa, H), stroke: 1.2pt))
    place(line(start: (xb, 16pt), end: (xb, H), stroke: 1.2pt))
    for (i, r) in rows.enumerate() {
      let (step, dir, label, ok) = r
      let y = 33pt + i * h
      let (x1, x2) = if dir == "r" { (xa, xb) } else { (xb, xa) }
      let y2 = y + 8pt
      if not ok { x2 = x1 + (x2 - x1) * 0.8; y2 = y + 6.5pt }
      place(line(start: (x1, y), end: (x2, y2), stroke: 1pt))
      if ok {
        let d = if dir == "r" { -1 } else { 1 }
        place(polygon(fill: black, (x2, y2), (x2 + d * 7pt, y2 - 3.6pt), (x2 + d * 7pt, y2 + 3pt)))
      } else { place(dx: x2 - 5pt, dy: y2 - 6pt, text(13pt, weight: "bold")[✕]) }
      if steps { place(dx: 0pt, dy: y - 4pt, text(9.5pt)[Step #step]) }
      place(dx: xa, dy: y - 11pt, box(width: xb - xa, align(center, box(fill: white, inset: (x: 4pt, y: 1pt), text(10pt, label)))))
    }
  })
}
#let doc-style(name, doc) = {
  set page(paper: "a4", margin: (x: 2.2cm, top: 1.8cm, bottom: 1.8cm), footer: context align(center, text(9pt)[#name · #counter(page).display()]))
  set text(font: "Arial", size: 11pt, lang: "en")
  set par(leading: 0.68em, spacing: 1.05em)
  set list(spacing: 0.75em)
  set enum(spacing: 0.75em)
  show math.equation: set text(font: "New Computer Modern Math", size: 12.5pt)
  show math.equation.where(block: true): set block(above: 13pt, below: 13pt)
  show heading.where(level: 1): it => block(width: 100%, above: 30pt, below: 12pt, sticky: true, stroke: (top: 1.2pt), inset: (top: 10pt), text(17pt, it.body))
  show heading.where(level: 2): it => block(above: 18pt, below: 10pt, sticky: true, text(12.5pt, it.body))
  doc
}
// Nguyên văn slide của giảng viên, keyword in đậm
#let sl(x) = x
