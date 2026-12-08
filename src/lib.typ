#import "@preview/nth:1.0.1": nths

#let today = datetime.today()
#let today_str = [
  #today.display("[month repr:long]")
  #nths(today.day()),
  #today.display("[year]").
]

#let indent = pad.with(left: 0.1in)

#let hwcoe_eed_logo_height = 0.75in
#let gator_eng_logo_text_gap = 0.1em
#let gator_eng_logo_height = hwcoe_eed_logo_height - 2 * 1em - 0.1em // make it a clean horizontal slice

#let first_page_extra_top_margin = 0.5in

#let color_palettes = (
  primary: (
    orange: rgb("#FA4616"),
    blue: rgb("#0021A5")
  ),
  secondary: (
    bottle_brush: rgb("#D32737"),
    yellow: rgb("#F2A900"),
    green: rgb("#22884C"),
    dark_blue: rgb("#002657"),
    purple: rgb("#6A2A60"),
  ),
  engineering: (
    light_orange: rgb("#F68A46"),
    dark_blue: rgb("#326698"),
    light_blue: rgb("#6C99C2"),
    bright_blue: rgb("#99D6EA"),
    light_green: rgb("#80BE63"),
    cool_gray: rgb("#BBBDC0"),
    gray_70: rgb("#6A6C6C"),
    gray_75: rgb("#5F6060"),
    gray_89: rgb("#3C3D3C"),
    gray_93: rgb("#303030")
  ),
  // university_logo: (
  //   blue: rgb("#263A97")
  // )
)

#let title(
  title: none,
  subtitle: none,
  program: [Program / Dept.],
  course: [ABC 1234],
  body: content
) = {
  set text(
    font: "Source Serif 4",
    size: 11pt,
  )

  set par(
    leading: 7pt,
    justify: true
  )

  show heading: it => {
    set text(font: "Liberation Sans", fill: color_palettes.primary.blue)
    set par(justify: false)
    it
  }

  show heading.where(level: 1): it => {
    set text(size: 18pt)
    it
  }

  show heading.where(level: 2): it => {
    set text(size: 14pt)
    it
  }

  // Level-3 headings are underlined, not bold.
  show heading.where(level: 3): set text(weight: "regular")
  show heading.where(level: 3): it => {
    set text(size: 12pt)
    // Underline metrics come from the font; Liberation Sans' sit on the baseline and cut through the letters.
    underline(offset: 2pt, stroke: 0.7pt, it)
  }

  // Code blocks are boxed so they read as code, sized to their content (not the full line);
  // inline code is left alone.
  show raw.where(block: true): it => block(box(
    fill: luma(247),
    stroke: 0.7pt + luma(190),
    inset: 8pt,
    radius: 2pt,
    it,
  ))
  show table: set par(justify: false)

  show list: set list(
    indent: 0.15in,
    body-indent: 0.15in,
    marker: [
      #v(-2pt)
      #text(sym.bullet, size: 16pt)
    ]
  )

  show enum: set enum(
    indent: 0.15in,
    body-indent: 0.15in,
  )

  show link: it => {
    if type(it.dest) in (str, label) {
      underline(text(fill: color_palettes.engineering.light_blue, it))
    } else {
      it
    }
  }

  set page(
    paper: "us-letter",
    margin: 1in,
    
    header: context [
      // Only on first page, add header
      #if counter(page).get() == (1,) {
        v(first_page_extra_top_margin)
        grid(
          columns: (auto, 1fr, auto),
          align: (left + top, center, right + top),
          image(
            "images/HW_EEd_RGB.png",
            height: hwcoe_eed_logo_height
          ),
          [],
          [
            #grid(
              rows: (gator_eng_logo_height, gator_eng_logo_text_gap, 1em, 1em),
              image(
                "images/EngineeringGator_orange.png",
                height: gator_eng_logo_height
              ),
              [],
              text(
                fill: color_palettes.primary.blue,
                program
              ),
              text(
                fill: color_palettes.primary.blue,
                course
              )
            )
          ]
        )
      }
    ],
    footer: context [
      // Revision and page enumeration
      #if counter(page).get() == (1,) {
        [Built on #today_str]
      }
      #h(1fr)
      #counter(page).display(
        "1 of 1",
        both: true,
      )
    ]
  )
  
  set document(
    title: title
  )

  v(first_page_extra_top_margin)

  pad(y: 1em,
    align(center,
      [
        #set par(justify: false)
        #text(
          [*#title*],
          font: "Liberation Sans",
          size: 24pt,
          fill: color_palettes.primary.blue,
        ) \
        #if subtitle != none {
          v(0in) // TODO huhhhh???
          text(
            subtitle,
            font: "Liberation Sans",
            size: 11pt,
            fill: color_palettes.primary.blue,
          )
        }
      ]
    )
  )

  body
}

// #show: doc => title(
//   title: "Equipment Demonstration",
//   // subtitle: [Safety? That's someone else's job.],
//   body: doc
// )

// = Overview
// In this activity, you will learn to use the standard lab equipment used
// for analog and digital computer development, including the
// #strong[function generator], #strong[oscilloscope], #strong[power
// supply], and #strong[digital multimeter]. You will be able to practice
// with the equipment in the lab before demonstrating its use and
// submitting your report. The estimated time for the demonstration is
// approx. 5 minutes.

// = Learning Objectives
// Upon successful completion of this lab, students should know how to...

// - Manually use a function generator, oscilloscope, power supply, and
//   multimeter for testing;
// - Debug hardware problems through test-driven troubleshooting; and
// - Interface with test equipment through a computer to collect data.

// = Specification
// After learning to use the equipment, you will need to
// #block[
//   #set enum(numbering: "1)")
//   + demonstrate its use during lab hours before the due date; and,
//   + complete exercises in the document and submit a report.
// ]

// #underline([*Note:*]) If many people show up on the same day to demonstrate, you may have to wait -- and may not be able to complete it on time as a result! There #strong[will not be special consideration given] to demonstrations delayed due to capacity issues in the days of and just before the due date.

// This demonstration will be completed in at least two steps:

// #indent[
//   == 1) Wave Generation & Display
//   Generate a 1kHz, +/#sym.minus 1V peak square wave with a +100mV offset using the
//   function generator. Display the resulting waveform on the oscilloscope
//   by adjusting position, scale, and trigger settings until displayed
//   waveform is not drifting and at least two full periods are on-screen.
//   Trigger on the rising edge of the waveform. The full positive and
//   negative peaks of the waveform should be visible.

//   == 2) Voltage Test
//   Using the +5V max channel of the power supply, determine the voltage
//   needed to supply 100mA of current to a 10$Omega$ resistor. Verify by placing
//   the digital multimeter (in current meter mode) in series with the
//   resistor and power supply set to the correct voltage. Set the power
//   supply current limit to 50mA and turn up the voltage. Show that current
//   through the resistor does not exceed 50mA.
// ]

// = Equipment
// This section describes the equipment in the lab, what it does, and how
// to use it.

// == Function Generator
// The #strong[function generator] is
// typically used to generate periodic (AC) waveforms and arbitrary
// waveforms (noise). It can be used to generate input signals for testing
// frequency-dependent circuits (e.g., filters or amplifiers) and clock
// signals for digital circuits.
// \[#link("https://www.batronix.com/pdf/Rigol/UserGuide/DG1000Z_UserGuide_EN.pdf")[Manual]\]
// \[#link("https://www.batronix.com/pdf/Rigol/ProgrammingGuide/DG1000Z_ProgrammingGuide_EN.pdf")[Programming]\]

// Users can select a #emph[#strong[waveform]] (e.g., sine, square, and
// ramp) and set #emph[#strong[amplitude]], #emph[#strong[frequency]],
// #emph[#strong[period]], #emph[#strong[phase]], and
// #emph[#strong[offset]]. This model can set up two outputs; we can
// connect a coaxial cable for each.

// // #box(image("media/image5.jpeg", height: 3.40903in, width: 2.55694in))

// #quote(block: true)[
//   The probe shown on the right is the typical way of connecting the
//   function generator outputs to the test circuit. Attach the BNC connector
//   (coaxial cable connector) to the instrument, the black alligator clip to
//   the circuit ground, and the red alligator clip to the circuit input.
// ]

// == Oscilloscope
// ...

// #grid(columns: (1fr, 1fr),
//   [
//     === Channels & Display
//     ...
//   ],
//   [
//     === Capture Controls
//     ...
//   ]
// )

// === Math & Special Operations
// The
// oscilloscope also has built-in functions that can be performed on
// recorded data via the #emph[#strong[math]] button -- e.g., Fast Fourier
// Transforms (FFTs). There are also additional options / menus for
// adjusting waveform capture.
// ]

// === Oscilloscope Probe
// The
// oscilloscope probe is the proper tool to use to connect to the circuit
// being measured. The #strong[tip] is used to connect to the measurement
// point on the circuit, and the #strong[ground clip] is used to reference
// the circuit ground. The #strong[attenuation switch] modifies the
// internal resistance of the probe, and in general is kept in the 10x
// position (meaning the voltage fed into the instrument is reduced by a
// factor of 10 from the true value by virtue of a voltage divider). This
// is used to increase the impedance of the probe to minimize its effect on
// the operation of the circuit. The #strong[channel ratio] must be setup
// properly for the probe you are using. Find this in the channel 1 and 2
// menus on the scope.
// ]

// == Power Supply
// The #strong[power supply] provides DC power (voltage or current) to a
// circuit. It allows the user to set the voltage / current output and
// limit the voltage output/current. It can be used to supply DC voltage
// (e.g., a 5V supply for a chip, or an input voltage to test a voltage
// regulator). \
// \[#link("https://tw.rigol.com/tw/Images/DP800_UserGuide_EN_tcm17-3049.pdf")[Manual]\]
// \[#link("https://www.batronix.com/pdf/Rigol/ProgrammingGuide/DP800_ProgrammingGuide_EN.pdf")[Programming]\]

// The power supply has three channels -- one with a max of 5V, and two at
// 30V -- with all up to 3A. Each channel has a selection button (to make
// it the current channel), terminal outputs (for voltage / current out),
// and an activation button (on / off). There is also a button to turn all
// channels on / off. There is also a “true ground” (chassis ground), but
// this should only be used when floating / relative voltage is not
// sufficient for the application.

// To set a constant voltage or current for the selected channel, choose
// “Voltage” or “Current” from the on-screen menu. Once selected, use the
// numeric pad to enter the value, and select the units using the “units”
// buttons. You can return to the previous digit using the “Back” button or
// reset the units using the “OK” button.
// ]

// == Digital Multimeter
// While the multimeter is generally only useful for checking the
// steady-state values, this model does have the ability to measure
// operating point of a circuit (power supply voltage/current) or
// resistance/continuity between two points (e.g., verifying output of a
// voltage regulator, checking for shorts between different traces on a
// printed circuit board before operation, or checking continuity on traces
// that are supposed to be connected.)

// The
// images to the right show the typical cables used with the multimeter and
// power supply. The left image shows simple banana-to-alligator leads. Use
// them to connect power and ground from the power supply to the test
// circuit. The image on the right shows the multimeter test probes. Use
// them to accurately probe a test point (and ground point) on the circuit
// being measured.

// = Remote Control
// Electrical test equipment has historically included a means of control
// through an external interface. One of the first implementations of this
// technique was by HP in the 1960s -- today known as the
// #link("https://en.wikipedia.org/wiki/IEEE-488")[GPIB] (General Purpose
// Interface Bus). Over time, engineers designed what is now known as the
// #link("https://en.wikipedia.org/wiki/Standard_Commands_for_Programmable_Instruments")[Standard Commands for Programable Instrumentation]
// (SCPI) protocol. The equipment in the lab supports this protocol through
// more modern electrical interfaces such as USB, TCP/IP, and RS-232
// (serial).

// #align(center,
//   [
//     ```
//     user@host-name ~/labs/equipment_demo> echo ":SYST:TIME?" | nc -w1
//     10.245.26.231 5555
//     15,51,49
//     ```
//     ^ Example of sending an SCPI command using netcat from a bash shell.
//   ]
// )

// Each set of benchtop equipment are on their own private LAN network. We
// can consult the product manual to learn how to find the IP address of
// our instruments. For example, the MSO2302A Oscilloscope's IP address can
// be through the #strong[Utility 🡪 LAN set] button sequence (should start
// \
// with #emph[169]).

// To be able to connect to them you must connect your computer to the
// network's packet switch via ethernet. If your computer does not have an
// ethernet port, use must you an ethernet to USB-C adapter (USB-C to USB-A
// adapters are available, upon request). Ethernet adapters may be found in
// the lab's stock; their cabinet is clearly marked, and it is your
// responsibility to find them.

// #underline[Note:] You #emph[may] need to change the ethernet link's
// configuration in your OS so that DHCP is disabled, and you use
// local-link IPV4 setup.

// = Report
// Students should complete these exercise prompts in their reports.

// + #emph[Warm-up:] Explain the terms #strong[volts per div] and
//   #strong[time per div] as applied to an oscilloscope. Where are they
//   indicated on the scope's display?

// + #emph[Warm-up:] You are designing a class-D audio amplifier that needs
//   a bipolar, +-12V DC power supply for the MOSFETs, as well as a 5V DC
//   supply to power to logic circuitry. Make a labelled diagram showing
//   how this could be done with power supplies available in our lab.

// + #emph[Scenario:] Carsten received a synth PCB he designed by mail. He
//   assembled the board and baked it in the reflow oven. He plugged it in
//   and... pop! The power supply was reversed. #emph[#strong[Oops!]]

//   #block[
//   #set enum(numbering: "a.", start: 1)
//   + Briefly describe how a programmable power supply and other equipment
//     could detect which component(s) were damaged with minimal risk
//     (#strong[hint]: faulty components get hot).

//   + With your help, Carsten was able to find and replace the broken
//     parts. He can program his microcontroller, but the SPI interfaced
//     DAC isn't working as he thinks it should. Briefly describe a
//     technique he could use to debug the circuit.
//   ]

// + You are a test engineer for a drone manufacturer. The flight-ops team
//   describes incidents where drones crash after an aggressive flight
//   maneuver. You think the high motor load during maneuvers is causing
//   the microcontroller to brown out. How could you test this hypothesis?

// + Construct
//   this simple, passive low-pass filter on a breadboard.

//   #block[
//   #set enum(numbering: "a.", start: 1)
//   + Calculate the theoretical cutoff frequency of this filter; Show your
//     calculations.

//   + Write a Python script to collect data on the frequency response of
//     the filter. Starting below the cutoff frequency and ending above,
//     use SCPI to iterate the function generator through a series of
//     frequencies and acquire the attenuation from the oscilloscope.
//     Capture at least 32 data points. Save the data in a file and use
//     #strong[matplotlib] to create a Bode plot for the circuit with
//     labelled axes, a title, and a marker of the experimental cutoff
//     frequency.

//   + Manually measure the resistor and capacitor using the multimeter and
//     use the values to recalculate the cutoff frequency. Does this match
//     the frequency from the Bode plot? If not, what might account for
//     discrepancies?
//   ]

// = Submission
// Your submission will consist of the following elements:

// - In-lab demonstration of your test-equipment knowledge.

// - Report in #strong[PDF format] submitted on Gradescope, containing your
//   answers to the prompts. Please use the provided report template.

// - Python code as a #strong[.py file] submitted on Gradescope.

// ---- Code display helpers ----
// Code display helpers. Each takes a fenced raw block, written as you would in any document.
// Boxes are as wide as their content (up to `code-max-width`), so `#align(center, source(...))` centres one.
// `breakable`: auto = may split across pages only when taller than ~14cm; false = never splits;
// true = may always split.

#let code-max-width = 6.3in   // the widest a code box gets: the text width less a little for indented sections
#let code-boxed(body, breakable: auto, width: auto, fill: luma(247), stroke: 0.7pt + luma(190), inset: 8pt, radius: 2pt) = context {
  let m = measure(body)
  let split = if breakable == auto { m.height > 14cm } else { breakable }
  block(width: if width == auto { calc.min(m.width + 2 * inset, code-max-width) } else { width }, breakable: split, fill: fill, stroke: stroke, inset: inset, radius: radius, { set align(left); set par(justify: false); body })
}

// One code line: a marker column, then the code. Wrapped text hangs under the code.
#let code-line(marker, gutter, it) = block(above: 0pt, below: 0pt, grid(columns: (gutter, auto), column-gutter: 0pt, marker, it))

#let code-muted = luma(150)

// The code's text with the indentation shared by all its lines removed (a block written inside an
// indented section keeps that indentation) and surrounding blank lines dropped.
#let code-text(code) = {
  let lines = code.text.split("\n")
  let used = lines.filter(l => l.trim() != "")
  let indent = if used.len() == 0 { 0 } else { calc.min(..used.map(l => l.len() - l.trim(at: start).len())) }
  lines.map(l => if l.len() >= indent { l.slice(indent) } else { l.trim(at: start) }).join("\n")
}

// Source code, with line numbers unless `numbers: false` (for command-line sessions, say).
#let source(code, breakable: auto, numbers: true, width: auto) = code-boxed(breakable: breakable, width: width, {
  let text-body = code-text(code)
  let digits = str(text-body.split("\n").len()).len()
  show raw.line: it => context {
    if numbers {
      let g = digits * 0.6em
      code-line(box(width: g, align(right, text(fill: code-muted, str(it.number)))), g + 1em, it)
    } else {
      code-line(none, 0pt, it)
    }
  }
  raw(text-body, lang: code.at("lang", default: none))
})

// Shell session in a terminal panel. A line that starts with a prompt is a command (the prompt is
// shown dimmed, then the command); every other line is output. A prompt is "$ " or a DOS-style
// prompt such as "V:\\project$ " or "Z:\\>".
#let code-prompt = regex("^(\\$|[A-Za-z]:\\S*?[$>]) ?(.*)$")
#let boxed-shell(lines, widest, breakable, width) = code-boxed(breakable: breakable, width: width, fill: rgb("#1e1e1e"), stroke: none, radius: 3pt, text(fill: rgb("#e6e6e6"), {
  show raw.line: it => {
    let (prompt, _) = lines.at(it.number - 1)
    context code-line(if prompt != none { text(fill: rgb("#9aa0a6"), prompt) } else { none }, (widest + 1) * 0.6 * text.size, if prompt != none { it } else { text(fill: rgb("#9aa0a6"), it) })
  }
  raw(lines.map(l => l.at(1)).join("\n"))
}))

#let shell(code, breakable: auto, width: auto) = {
  let lines = code-text(code).split("\n").map(l => {
    let m = l.match(code-prompt)
    if m != none and (m.captures.at(0) != "$" or l.starts-with("$ ")) { (m.captures.at(0), m.captures.at(1)) } else { (none, l) }
  })
  let widest = calc.max(..lines.map(l => if l.at(0) == none { 0 } else { l.at(0).len() }))
  boxed-shell(lines, widest, breakable, width)
}
// Directory tree from an indented list (two spaces per level). Names ending in "/" are folders.
#let dir-tree(code, breakable: auto) = {
  let items = code-text(code).split("\n").filter(l => l.trim() != "").map(l => {
    let name = l.trim(at: start)
    (depth: calc.quo(l.len() - name.len(), 2), name: name)
  })
  let n = items.len()
  // is item i the last child of its parent?
  let is-last(i) = {
    let d = items.at(i).depth
    let last = true
    for j in range(i + 1, n) {
      if items.at(j).depth < d { break }
      if items.at(j).depth == d { last = false; break }
    }
    last
  }
  let lines = ()
  for i in range(n) {
    let d = items.at(i).depth
    if d == 0 { lines.push(items.at(i).name); continue }
    let prefix = ""
    for lvl in range(1, d) {
      // the nearest earlier item at this level is the ancestor
      let a = range(0, i).rev().find(j => items.at(j).depth == lvl)
      prefix += if is-last(a) { "    " } else { "│   " }
    }
    prefix += if is-last(i) { "└── " } else { "├── " }
    lines.push((prefix, items.at(i).name))
  }
  code-boxed(breakable: breakable, lines.map(l => {
    let (prefix, name) = if type(l) == str { ("", l) } else { l }
    raw(prefix) + if name.ends-with("/") { text(weight: "bold", fill: rgb("#0021a5"), raw(name)) } else { raw(name) }
  }).join(linebreak()))
}

// A function or member signature, set in the code font with no box, with its description written below.
#let sig(code, lang: "cpp") = block(above: 1em, below: 0.3em, breakable: false,
  raw(code-text(code), lang: code.at("lang", default: lang)))
