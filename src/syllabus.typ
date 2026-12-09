// The long-standing HWCoE print syllabus (https://www.eng.ufl.edu/academics/syllabi/), rebuilt in typst.
// Modeled on the Word syllabi in use since ~2019 (CEN 3907C, COP 2271, EEL 3003): letter paper with
// 0.5in margins, a centered title block, bold-italic section headings with no rules, black-ruled
// tables with a light-blue header row, blue schedule entries, and a two-line blue bold-italic footer.
#import "colors.typ": color_palettes
#import "syllabus-policies.typ": *

#let syl-blue = rgb("#0070C0")        // footer, schedule entries (the Word template's blue)
#let syl-link = rgb("#0000FF")
#let syl-red = color_palettes.secondary.bottle_brush
#let syl-head = rgb("#B8CCE4")        // table header row
#let syl-rule = 0.6pt + black

// ---- people --------------------------------------------------------------------------------------

// One person. Everything but the name is optional; `role` prints in italics on its own line under the name; `links` is a list of (label, url) pairs for a
// booking page, website, etc.:  links: (([Book a meeting], "https://..."),)
#let person(name, email: none, phone: none, office: none, hours: none, role: none, links: ()) = box({
  set par(justify: false, leading: 0.5em)
  let lines = ()
  if email != none { lines.push(link("mailto:" + email, email)) }
  if phone != none { lines.push(phone) }
  if office != none { lines.push([Office: #office]) }
  if hours != none { lines.push([Office hours: #hours]) }
  for (label, url) in links { lines.push(link(url, label)) }
  let head = strong(name)
  // Everything is left-aligned inside the box; the box itself is centered in its column by `people`.
  align(left, (head, ..if role != none { (emph(role),) } else { () }, ..lines).join(linebreak()))
})

// A heading with its people laid out side by side (2 instructors, 3 TAs): `#people([Instructors], a, b)`.
#let people(label, ..persons) = {
  let ps = persons.pos()
  block(sticky: true, width: 100%, align(center, text(weight: "bold", style: "italic", label)))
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

// A horizontal marker between the course's own content and the College and University statements
// that follow it (`uf-policies`, `hwcoe-statements`).
#let standard-messaging(label: [College and University Standard Policies], note: none) = block(breakable: false, above: 1.6em, below: 0.6em, {
  grid(columns: (1fr, auto, 1fr), column-gutter: 0.7em, align: horizon,
    line(length: 100%, stroke: 1.5pt + syl-blue),
    text(weight: "bold", style: "italic", fill: syl-blue, label),
    line(length: 100%, stroke: 1.5pt + syl-blue))
  if note != none { v(0.35em); align(center, text(size: 9pt, style: "italic", note)) }
})

// ---- visual calendar -----------------------------------------------------------------------------

#let cal-fill = (due: rgb("#F68A46"), talk: syl-head, off: luma(215), check: rgb("#D9EAC8"), plain: none)
#let month-names = ("January", "February", "March", "April", "May", "June", "July", "August", "September", "October", "November", "December")

// A mark is (date: datetime(...), kind: "due" | "talk" | "off" | "check", code: "A", edge: [First day]). `edge` is optional and
// outlines the day with a label, for the first and last day of classes. Several marks on one day are merged.
#let cal-lookup(marks) = {
  let look = (:)
  for m in marks {
    let k = m.date.display("[year]-[month]-[day]")
    let edge = m.at("edge", default: none)
    if k in look {
      let old = look.at(k)
      look.insert(k, (kind: old.kind, code: (old.code, m.code).filter(c => c != "").join(" "), edge: if edge != none { edge } else { old.edge }))
    } else { look.insert(k, (kind: m.kind, code: m.code, edge: edge)) }
  }
  look
}

// One month. With `week1` (the Monday of week 1) a "Wk" column numbers the instructional weeks, 1 to `weeks`.
#let calendar-month(year, month, look, week1: none, weeks: 15, breaks: ()) = {
  let first = datetime(year: year, month: month, day: 1)
  let next = if month == 12 { datetime(year: year + 1, month: 1, day: 1) } else { datetime(year: year, month: month + 1, day: 1) }
  let ndays = int((next - first).days())
  let lead = calc.rem(first.weekday(), 7)    // weeks start on Sunday
  let wk = text.with(size: 7pt, fill: luma(110))
  let cells = (wk[Wk],) + ("S", "M", "T", "W", "T", "F", "S").map(d => align(center, text(size: 7.5pt, weight: "bold", d)))
  for row in range(calc.ceil((lead + ndays) / 7)) {
    // The Monday of this row, to find its instructional week.
    let monday = first + duration(days: row * 7 - lead + 1)
    // Weeks off (`breaks`, each the Monday of a week) are not counted and get no number.
    let is-break = breaks.any(b => b.display("[year]-[month]-[day]") == monday.display("[year]-[month]-[day]"))
    let n = if week1 == none { none } else { int((monday - week1).days() / 7) + 1 - breaks.filter(b => b < monday).len() }
    cells.push(align(horizon + center, if n != none and not is-break and n >= 1 and n <= weeks { wk[#n] } else { [] }))
    for col in range(7) {
      let d = row * 7 + col - lead + 1
      if d < 1 or d > ndays { cells.push([]); continue }
      let m = look.at(datetime(year: year, month: month, day: d).display("[year]-[month]-[day]"), default: none)
      let edge = if m != none { m.edge }
      cells.push(box(width: 100%, height: 0.43in, inset: 2.5pt, fill: if m != none { cal-fill.at(m.kind) },
        stroke: if edge != none { 1.4pt + syl-red } else { 0.4pt + luma(190) }, {
        text(size: 7pt)[#d]
        if m != none and m.code != "" { place(center + bottom, dy: 0.5pt, par(leading: 0.3em, justify: false, text(size: 6.5pt, weight: "bold", align(center, m.code)))) }
        if edge != none { place(top + right, dx: -1.5pt, dy: 1pt, text(size: 5.5pt, weight: "bold", fill: syl-red, edge)) }
      }))
    }
  }
  block(breakable: false, {
    align(center, text(weight: "bold", [#month-names.at(month - 1) #year]))
    v(0.2em)
    grid(columns: (1.2em,) + (1fr,) * 7, gutter: 1.5pt, ..cells)
  })
}

// Month grids two across, then a key. `legend` is a list of (category title, ((code, meaning), ...)).
//   (`breaks`: Mondays of weeks with no class, not numbered and not counted.)
//   #semester-calendar(year: 2027, months: (1, 2, 3, 4), week1: datetime(...), marks: (...), legend: ((`M3`, [Alpha Build]), ...))
#let semester-calendar(year: none, months: (), marks: (), legend: (), week1: none, weeks: 15, breaks: ()) = {
  v(0.4em)
  let look = cal-lookup(marks)
  grid(columns: (1fr, 1fr), column-gutter: 14pt, row-gutter: 12pt, ..months.map(m => calendar-month(year, m, look, week1: week1, weeks: weeks, breaks: breaks)))
  v(0.6em)
  let used = marks.map(m => m.kind).dedup()
  let key(kind, label) = if kind in used { (box(width: 0.9em, height: 0.9em, fill: cal-fill.at(kind), stroke: 0.4pt + luma(150)), label) } else { () }
  let outlined = if marks.any(m => "edge" in m) { (box(width: 0.9em, height: 0.9em, stroke: 1.4pt + syl-red), [First and last day of classes]) } else { () }
  text(size: 8.5pt, block(breakable: false, {
    let items = (("due", [Due]), ("check", [Check-In]), ("talk", [Presentations]), ("off", [No class / holiday])).map(((k, l)) => key(k, l)).flatten() + outlined
    grid(columns: (auto,) * items.len(), column-gutter: 0.5em, align: horizon + left,
      ..items.enumerate().map(((i, x)) => if calc.even(i) { x } else { x + h(1.2em) }))
    v(0.4em)
    grid(columns: (1fr, 1fr), column-gutter: 14pt, row-gutter: 0.8em, ..legend.map(((title, items)) => block(breakable: false, {
      text(weight: "bold", style: "italic", title)
      v(0.25em)
      grid(columns: (1.8em, 1fr), column-gutter: 0.3em, row-gutter: 0.3em, ..items.map(((c, t)) => (strong(c), t)).flatten())
    })))
  }))
}

// One row per instructional week with its dates, meetings and events, and what is due.
//   #week-schedule(start: datetime(year: 2027, month: 1, day: 11), weeks: (
//     (events: ([MLK Day (Mon)],), due: ([Syllabus Quiz],)),
//     (events: ([Check-In],), due: ([*Alpha Build*], [Alpha Test Plan])),
//   ))
// `start` is the Monday of week 1. A week may also be `(break: [Spring Break])` for a week off.
// Each entry is content: use *bold* for the deliverables that carry the most weight.
#let week-schedule(start: none, weeks: ()) = {
  let day(d) = d.display("[month repr:short] [day padding:none]").replace(" ", " ")
  let span(w) = {
    let a = start + duration(weeks: w)
    let b = a + duration(days: 4)
    if a.month() == b.month() { [#day(a)–#b.day()] } else { [#day(a) – #day(b)] }
  }
  let list(items) = if items.len() == 0 { [] } else { items.join(linebreak()) }
  let n = 0
  let rows = ()
  for (i, w) in weeks.enumerate() {
    if "break" in w {
      rows += (table.cell(colspan: 4, fill: luma(235), align: center, emph(span(i) + [: ] + w.break)),)
    } else {
      n += 1
      rows += ([#n], box(span(i)), list(w.at("events", default: ())), list(w.at("due", default: ())))
    }
  }
  show table.cell: set par(justify: false)
  table(
    columns: (auto, auto, 1fr, 1.6fr), align: (center, left, left, left), inset: (x: 5pt, y: 3.5pt), stroke: syl-rule,
    table.header(hcell(align: center)[Week], hcell[Dates], hcell[Meetings and events], hcell[Due]),
    ..rows,
  )
  text(size: 9pt)[Items are due by the time listed on Canvas for that week.]
}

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
    linebreak()
    code
    for d in details { linebreak(); d }
    v(0.4em)
  }

  body
}
