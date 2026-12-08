// The long-standing HWCoE print syllabus (https://www.eng.ufl.edu/academics/syllabi/), rebuilt in typst.
// Modeled on the Word syllabi in use since ~2019 (CEN 3907C, COP 2271, EEL 3003): letter paper with
// 0.5in margins, a centered title block, bold-italic section headings with no rules, black-ruled
// tables with a light-blue header row, blue schedule entries, and a two-line blue bold-italic footer.
#import "colors.typ": color_palettes
#import "syllabus-policies.typ": *

#let syl-blue = rgb("#0070C0")        // footer, schedule entries (the Word template's blue)
#let syl-link = rgb("#0000FF")
#let syl-head = rgb("#B8CCE4")        // table header row
#let syl-rule = 0.6pt + black

// ---- people --------------------------------------------------------------------------------------

// One person. Everything but the name is optional; `links` is a list of (label, url) pairs for a
// booking page, website, etc.:  links: (([Book a meeting], "https://..."),)
#let person(name, email: none, phone: none, office: none, hours: none, role: none, links: ()) = box({
  set par(justify: false, leading: 0.5em)
  let lines = ()
  if email != none { lines.push(link("mailto:" + email, email)) }
  if phone != none { lines.push(phone) }
  if office != none { lines.push([Office: #office]) }
  if hours != none { lines.push([Office hours: #hours]) }
  for (label, url) in links { lines.push(link(url, label)) }
  let head = strong(name) + if role != none [ (#role)]
  // Everything is left-aligned inside the box; the box itself is centered in its column by `people`.
  align(left, (head, ..lines).join(linebreak()))
})

// A heading with its people laid out side by side (2 instructors, 3 TAs): `#people([Instructors], a, b)`.
#let people(label, ..persons) = {
  let ps = persons.pos()
  block(sticky: true, width: 100%, align(center, text(weight: "bold", style: "italic", label + ":")))
  v(0.1em)
  grid(columns: (1fr,) * calc.max(ps.len(), 1), column-gutter: 1em, row-gutter: 0.8em, align: center + top, ..ps)
}

// ---- schedule, grading ----------------------------------------------------------------------------

// Label/description pairs, flat: week ranges with blue descriptions, as in the Word template.
//   #schedule([Weeks 0-2], [Alpha Build], [Weeks 3-5], [Beta Build])
#let schedule(..items) = {
  let cells = items.pos().chunks(2).map(r => (r.at(0), text(fill: syl-blue, r.at(1)))).flatten()
  block(breakable: false, grid(columns: (auto, 1fr), column-gutter: 1.2em, row-gutter: 0.5em, ..cells))
}

#let hcell(body, ..args) = table.cell(fill: syl-head, ..args, strong(body))

// Percent -> letter -> grade points, as the UF catalog defines them.
#let grade-scale(scale: (
  ("93–100", "A", "4.00"), ("90–92", "A-", "3.67"), ("87–89", "B+", "3.33"), ("83–86", "B", "3.00"),
  ("80–82", "B-", "2.67"), ("77–79", "C+", "2.33"), ("73–76", "C", "2.00"), ("70–72", "C-", "1.67"),
  ("67–69", "D+", "1.33"), ("63–66", "D", "1.00"), ("60–62", "D-", "0.67"), ("0–59", "E", "0.00"),
)) = block(breakable: false, table(
  columns: 3, align: left, inset: (x: 5pt, y: 3pt), stroke: syl-rule,
  table.header(hcell[Percent], hcell[Grade], hcell[Grade Points]), ..scale.flatten(),
))

// Weighted assignments: groups of (heading, ((name, points, percent), ...)) with a total row.
#let grading-table(..groups) = {
  let rows = ()
  let pts-total = 0
  let pct-total = 0
  for (name, items) in groups.pos() {
    rows.push(table.cell(colspan: 3, align: center, strong(emph(name))))
    for (what, pts, pct) in items {
      rows += (what, [#pts], [#pct%])
      pts-total += if type(pts) == int { pts } else { 0 }
      pct-total += pct
    }
  }
  block(breakable: false, table(
    columns: (1fr, auto, auto), align: (left, center, center), inset: (x: 5pt, y: 3pt), stroke: syl-rule,
    table.header(hcell[Assignment], hcell(align: center)[Points], hcell(align: center)[Percent]),
    ..rows,
    strong(emph[Total]), table.cell(align: center, strong[#pts-total]), table.cell(align: center, strong[#pct-total%]),
  ))
}

// ABET outcomes: ((text, coverage), ...), coverage "High", "Medium", "Low" or "" (not covered).
#let outcomes(..rows) = {
  let cells = rows.pos().enumerate().map(((i, r)) => ([#(i + 1).], r.at(0), r.at(1))).flatten()
  block(table(
    columns: (auto, 1fr, 1.3in), align: left, inset: (x: 5pt, y: 4pt), stroke: syl-rule,
    table.header(table.cell(colspan: 2, fill: syl-head, strong[Outcome]), hcell[Coverage#super[\*]]), ..cells,
  ))
  text(size: 9pt)[#super[\*]Coverage is given as high, medium, or low. An empty box indicates that this outcome is not covered or assessed in the course.]
}

// ---- the document ---------------------------------------------------------------------------------

#let syllabus(
  title: none,       // "Computer Engineering Design 2"
  code: none,        // "CEN 4908C"
  term: none,        // "Spring 2025"
  details: (),       // extra centered lines under the title, e.g. class periods and sections
  names: none,       // footer second line, e.g. "Blanchard, Conde"
  body: content,
) = {
  set document(title: title + " Syllabus: " + code + ", " + term)
  set text(font: "Source Serif 4", size: 10.5pt)
  set par(leading: 0.55em, spacing: 0.8em, justify: false)

  show heading: it => block(above: 1.1em, below: 0.4em, sticky: true, text(size: 10.5pt, weight: "bold", style: "italic", it.body))
  show heading.where(level: 2): it => block(above: 0.9em, below: 0.35em, sticky: true, text(size: 10.5pt, weight: "regular", style: "italic", underline(it.body)))
  show heading.where(level: 3): it => block(above: 0.7em, below: 0.25em, sticky: true, text(size: 10.5pt, weight: "bold", it.body))

  show link: it => if type(it.dest) == str { underline(text(fill: syl-link, it)) } else { it }
  show table: set par(justify: false)

  set list(indent: 0.15in, body-indent: 0.5em, spacing: 0.45em)
  set enum(indent: 0.15in, body-indent: 0.5em, spacing: 0.45em)

  set page(
    paper: "us-letter",
    margin: (x: 0.5in, top: 0.5in, bottom: 0.85in),
    footer: context {
      set text(size: 10pt, weight: "bold", style: "italic", fill: syl-blue)
      set par(leading: 0.5em)
      grid(columns: (1fr, auto), row-gutter: 0.5em,
        [#title, #code], [Page #counter(page).display()],
        [#names, #term], [])
    },
    footer-descent: 0.2in,
  )

  // Title block
  {
    set align(center)
    text(size: 12pt, weight: "bold", title)
    linebreak()
    text(style: "italic", weight: "bold")[Academic Term:] + [ #term]
    for d in details { linebreak(); d }
    linebreak()
    code
    v(0.4em)
  }

  body
}
