// Run from the repo root.
// Submission:
//   typst compile --root . --font-path slides/fonts --input handout=true slides/slides.typ
// Presentation:
//   typst compile --root . --font-path slides/fonts slides/slides.typ slides/presentation.pdf
//   typst eval --root . --font-path slides/fonts --in slides/slides.typ 'query(<pdfpc-file>).first().value' > slides/presentation.pdfpc

#import "@preview/touying:0.8.0": *
#import themes.simple: *
#import "@preview/fletcher:0.6.0" as fletcher: diagram, edge, node

#let bg = rgb("#FAF6EE")
#let ink = rgb("#1A1815")
#let muted = rgb("#5C5750")
#let blue = rgb("#BFD8F0")
#let blue-deep = rgb("#2E5F8F")
#let sand = rgb("#F0E6D3")
#let seafoam = rgb("#8FE3C0")
#let seafoam-soft = rgb("#DFF5E9")
#let coral = rgb("#FF6B4A")
#let paper = rgb("#FFFDF8")
#let pink-sand = rgb("#F7EEED")
#let blue-soft = rgb("#E6EFF9")
#let seafoam-deep = rgb("#00785C")
#let coral-soft = rgb("#FFE1D9")

#let diagram = diagram.with(edge-stroke: 2pt + ink, mark-scale: 70%)
#let edge = edge.with(label-sep: 5pt)

#let display = text.with(font: "Truculenta", weight: 700, tracking: -0.03em)
// Capitals to small caps; Truculenta has no small caps, so keep this out of headings.
#let ac = text.with(features: ("c2sc",))

// Hard offset shadow, same as --shadow-block on the site.
#let card(fill: paper, inset: 14pt, body) = block(breakable: false, inset: (right: 6pt, bottom: 6pt), layout(size => {
  let face = block(fill: fill, stroke: 2pt + ink, inset: inset, clip: true, width: size.width - 6pt, body)
  place(dx: 6pt, dy: 6pt, block(fill: ink, width: size.width - 6pt, height: measure(face).height))
  face
}))

#let by(name) = place(top + right, dy: -47pt, dx: -1.4cm, box(
  fill: seafoam-soft,
  stroke: 1.5pt + ink,
  inset: (x: 10pt, y: 5pt),
  text(size: 14pt, fill: ink)[Presenter: *#name*],
))

#let section-slide(config: (:), body) = touying-slide-wrapper(self => {
  self = utils.merge-dicts(self, config-page(fill: blue, header: none, footer: none), config)
  touying-slide(
    self: self,
    setting: it => align(horizon, it),
    body + display(size: 56pt, utils.display-current-heading(level: 1)),
  )
})

#show: simple-theme.with(
  aspect-ratio: "16-9",
  header: none,
  header-right: box(image("/slides/images/swinburne-logo-small.svg", height: 1cm)),
  footer: text(fill: muted)[Core Technology · #ac[COS]10026],
  footer-right: none,
  subslide-preamble: block(below: 1em)[
    #display(size: 34pt, utils.display-current-heading(level: 2))
    #v(-0.5em)
    #line(length: 3cm, stroke: 4pt + coral)
  ],
  config-page(fill: bg, margin: (x: 1.8cm, top: 1.9cm, bottom: 1.4cm)),
  config-common(
    new-section-slide-fn: section-slide,
    receive-body-for-new-section-slide-fn: true,
    handout: sys.inputs.at("handout", default: "false") == "true",
  ),
  config-colors(primary: blue-deep, neutral-light: muted),
  config-info(title: [Core Technology], subtitle: [COS10026 Web Technology]),
)

#set text(font: "Alegreya Sans", size: 23pt, fill: ink)
#set par(leading: 0.55em)
#set list(marker: text(fill: coral)[▸], spacing: 0.9em)
#show raw: set text(font: "DejaVu Sans Mono", size: 0.8em)
#show raw.where(block: true): set text(size: 13pt)
#show raw.where(block: true): block.with(
  fill: paper,
  inset: 14pt,
  stroke: 1.5pt + ink,
  width: 100%,
)

#let flow-node(pos, body, fill: paper, name: none) = node(
  pos,
  body,
  fill: fill,
  stroke: 2pt + ink,
  inset: 12pt,
  name: name,
)
// A fletcher diagram that reveals at each pause; hidden parts still take their space.
#let flowchart = touying-reducer.with(reduce: diagram, cover: fletcher.cetz.draw.hide.with(bounds: true))

#title-slide[
  #by("Doanh")
  #pdfpc.config(default-transition: (type: "fade", duration-seconds: 0.3))
  #align(left)[
    #image("/slides/images/swinburne-logo.svg", height: 2cm)
    #display(size: 64pt)[COS10026 Presentation]
    #v(1em)
    #text(size: 18pt, fill: muted)[
      Core Technology Group \
      Phan Cong Minh · Nguyen Quang Dang · Pham Trong Quang · Le Man Doanh
    ]
  ]
]

= Intro & Background

#by("Doanh")

== Meet the Team

#by("Doanh")

#let member(name, role) = card[*#name* \ #text(size: 19pt, fill: muted, role)]
#grid(
  columns: (1fr, 1fr),
  gutter: 18pt,
  member[Phan Cong Minh][Jobs table + job search],
  member[Nguyen Quang Dang][Project lead · manager login + dashboard],

  member[Pham Trong Quang][Application form + server-side processing],
  member[Le Man Doanh][#ac[PHP] includes + database-driven About page],
)

#speaker-note[
  Each person introduces themselves in one line, covering both parts:

  Minh did the About page in Part 1 and the jobs table plus search in Part 2.

  Dang did the homepage and its CSS graphics in Part 1, then led Part 2 and built login and `manage.php`.

  Quang did the application form in Part 1 and its server-side processing in Part 2.

  Doanh did the jobs page in Part 1, then converted the site to PHP includes and moved the About page into the database.
]

== Assignment

#by("Minh")

#card(fill: blue)[
  *Topic G04: Educational Technology Company* \
  #text(
    size: 19pt,
  )[Digital learning tools, hiring web developers and designers for accessible, inclusive online education]
]
#v(0.2em)
#grid(
  columns: (1fr, 1fr),
  gutter: 18pt,
  card(fill: sand)[
    *Part 1: Static Front End*
    - 4 pages in #ac[HTML]5 + #ac[CSS]
    - Client-side validation only
    - No framework(s)
  ],
  card(fill: seafoam-soft)[
    *Part 2: Dynamic Back End*
    - Converted to #ac[PHP] + #ac[SQL]
    - Additional server-side validation
    - Manager dashboard
  ],
)

#speaker-note[
  Our topic was G04: an EdTech company that builds digital learning tools and platforms and is hiring web developers and designers to support accessible, inclusive online education. Accessibility and inclusion run through everything we show next.

  Part 1 was the recruitment site for that company: home, jobs, apply and about, hand-written with no frameworks.

  Part 2 turned every page into PHP, moved jobs and team details into MySQL, validated applications on the server and stored them as EOIs (expressions of interest), and added a login so HR managers can search, sort, update and delete EOIs.

  Keep this short: the markers know the brief.
]

== Site Map

#by("Minh")

#let chip(name, fill) = box(
  fill: fill,
  stroke: 1pt + ink,
  inset: (x: 5pt, y: 2pt),
  text(size: 12pt, raw(name)),
)
#let jobs-t = chip("jobs", blue)
#let eoi-t = chip("eoi", seafoam-soft)
#let user-t = chip("user", sand)
#let about-t = chip("about", pink-sand)

// Shadowed card sized to its content, so fletcher can measure it.
#let page-card(file, what, ..tables) = context {
  let face = block(fill: paper, stroke: 2pt + ink, inset: (x: 9pt, y: 5pt), align(left)[
    #text(size: 17pt, weight: "bold", raw(file)) \
    #text(size: 14pt, fill: muted, what)
    #if tables.pos().len() > 0 [ \ #tables.pos().join(h(3pt))]
  ])
  let (width, height) = measure(face)
  box(inset: (right: 5pt, bottom: 5pt), {
    place(dx: 5pt, dy: 5pt, box(width: width, height: height, fill: ink))
    face
  })
}
#let lane(enclose, fill) = node(
  enclose: enclose,
  fill: fill,
  stroke: (paint: muted, thickness: 1.5pt, dash: "dashed"),
  inset: 9pt,
  snap: false,
  layer: -2,
)
#let tag(it) = text(size: 15pt, weight: "bold", fill: blue-deep, tracking: 0.04em, smallcaps(all: true, it))

#v(-0.6em)
#[
  #set text(size: 15pt)
  #align(center + horizon, flowchart(
    spacing: (52pt, 34pt),
    node-inset: 0pt,
    node((0, 1), align(left)[#tag[Public] \ #text(size: 15pt, fill: muted)[linked in `nav.inc`]], name: <public>),
    node((0, 0), page-card("index.php", [Landing pitch]), name: <index>),
    node((1, 0), page-card("jobs.php", [Open roles], jobs-t), name: <jobs>),
    node((2, 0), page-card("apply.php", [#ac[EOI] form], jobs-t), name: <apply>),
    node((3, 0), page-card("about.php", [The team], about-t), name: <about>),
    edge(<index>, <jobs>, "-|>"),
    edge(<jobs>, <apply>, "-|>", [job\_ref]),
    pause,

    node((1, 1), page-card("search.php", [Keyword search], jobs-t), name: <search>),
    node((2, 1), page-card("process_eoi.php", [Validate + save], jobs-t, eoi-t), name: <process>),
    edge(<jobs>, <search>, "-|>", ac[GET], label-side: left),
    edge(<apply>, <process>, "-|>", ac[POST], label-side: left),
    // A lane must follow the nodes it encloses, but this one shows from the first step.
    meanwhile,
    lane((<index>, <about>, <search>, <process>, <public>), blue-soft),
    pause,
    pause,

    node((0, 2), align(left)[#tag[Manager only] \ #text(size: 15pt, fill: muted)[via footer link]], name: <manager>),
    node((1, 2), page-card("login.php", [Sign in], user-t), name: <login>),
    node((2, 2), page-card("manage.php", [#ac[EOI] dashboard], eoi-t), name: <manage>),
    node((3, 2), page-card("logout.php", [End session]), name: <logout>),
    lane((<login>, <logout>, <manager>), pink-sand),
    edge(<login>, <manage>, "-|>", [session], shift: 7pt),
    edge(<manage>, <login>, "--|>", stroke: 1.5pt + muted, [signed out], shift: 7pt, label-side: left),
    edge(<manage>, <logout>, "-|>", ac[POST]),
  ))
  #v(0.4em)
  #meanwhile
  #align(center)[
    #(jobs-t, eoi-t, user-t, about-t).join(h(4pt))
    #h(6pt)
    #text(size: 17pt, fill: muted)[MySQL tables]
  ]
]

#speaker-note[
  Blue lane: the four public pages in the nav. Jobs links to `search.php` for keyword search, and each job's apply button passes its `job_ref` to `apply.php`, which posts to `process_eoi.php`.

  The chips on each card show which MySQL tables that page touches, in the same colours as the schema slides: jobs, search and the apply dropdown read `jobs`, `process_eoi.php` writes `eoi`, `manage.php` reads and updates it, About reads `about`, and login checks `user`.

  Pink lane: the manager area, reached from the footer link. `manage.php` redirects to `login.php` when you're signed out, and `logout.php` only accepts a POST.

  Every page shares `header.inc`, `nav.inc` and `footer.inc`; pages that use the database or session also load `functions.inc`.

  Demo: switch to the browser and walk through the live homepage. Core Technology is our G04 company, selling learning platforms to schools and universities. Behind the jokes, it sells bespoke, WCAG-compliant platforms that work for every student.
]

= Design & Layout

#by("Quang")

== Palette: Inspired by Guitars

#by("Dang")

#let swatch(c, name, hex, fender) = stack(
  spacing: 6pt,
  box(width: 100%, height: 2.1cm, fill: c, stroke: 2pt + ink),
  text(size: 18pt, weight: "bold", name),
  text(size: 19pt, fill: muted, raw(hex)),
  text(size: 15pt, fill: blue-deep, fender),
)
#grid(
  columns: (1fr,) * 6,
  column-gutter: 14pt,
  row-gutter: 18pt,
  swatch(bg, "Cream", "#FAF6EE", "Olympic White"),
  swatch(pink-sand, "Pink sand", "#F7EEED", "Shell Pink"),
  swatch(sand, "Sand", "#F0E6D3", "Desert Sand"),
  swatch(coral, "Coral", "#FF6B4A", "Tahitian Coral"),
  swatch(muted, "Muted", "#5C5750", "Charcoal Frost Metallic"),
  swatch(ink, "Ink", "#1A1815", "Black"),

  swatch(blue-soft, "Blue soft", "#E6EFF9", "Ice Blue Metallic"),
  swatch(blue, "Pastel blue", "#BFD8F0", "Sonic Blue"),
  swatch(blue-deep, "Deep blue", "#2E5F8F", "Lake Placid Blue"),
  swatch(seafoam-soft, "Seafoam soft", "#DFF5E9", "Surf Green"),
  swatch(seafoam, "Seafoam", "#8FE3C0", "Sea Foam Green"),
  swatch(seafoam-deep, "Seafoam deep", "#00785C", "Sherwood Green Metallic"),
)

#speaker-note[
  Ever since I was a kid, a big part of my
  fascination has been that of guitars and basses, especially the electric type.

  A lot of guitars only stand out because of
  their bold colors and their no-compromise approach to
  appealing to everyone, so for me it's extremely personal.

  All of these colors are all tested against
  each others
  in order to comply with accessibility
  standards.
]

== Anti-AI Design

#by("Quang")

#let anti(title, fill, body) = card(fill: fill)[
  #display(size: 24pt)[Anti #title]
  #v(-0.4em)
  #text(size: 18pt, body)
]
#grid(
  columns: (1fr, 1fr),
  gutter: 18pt,
  anti([Dashboards], sand)[
    No tiny low contrast texts, no eyebrows texts before every headings, no gradient backgrounds.
  ],
  anti([Inter], blue-soft)[
    #display[Truculenta] + Alegreya Sans. This combination was settled after roughly 4 hours of research + countless more hours kerning.
  ],

  anti([Corporate], pink-sand)[Hand-drawn graphics and stickers à la Neo Brutalism.],
  anti([Thoughtlessness], seafoam-soft)[We keep it simple stupid.],
)

#speaker-note[
  A lot of sites now look AI-generated: white or grey backgrounds, purple-to-blue gradients, Inter everywhere, rounded glassy cards and emoji icons. We designed against it.

  Warm: the background is cream with a subtle paper-grain SVG, and text is a warm near-black (`#1A1815`).

  Typography: Truculenta for every heading at weight 700 with -0.03em letter spacing, Alegreya Sans for body text, and small uppercase labels with wide letter spacing. Both fonts are self-hosted WOFF2 files, so there's no request to Google Fonts.

  Playful: hand-drawn arrow SVGs point to the next section, an arm cut-out "places" stickers on the homepage, and the `--shadow-block` hard shadow (`8px 8px 0`) makes panels look like printed cards. It goes on static blocks only, so it never reads as clickable.

  Cohesive: the same tokens, shadow and borders everywhere, so every page feels like the same product. These slides use the same palette and fonts.
]

== Layout & Motions

#by("Dang")

#[
  #set text(size: 19pt)
  #set list(spacing: 0.7em)
  #grid(
    columns: (1fr, 1fr),
    gutter: 18pt,
    card(fill: sand)[
      #display(size: 24pt)[Layout]
      - Shared header, nav and footer
      - Alternating full-width panels
      - Mobile first: one column by default
      - Breakpoints at `40rem`, `56rem`, `768px`
    ],
    card(fill: seafoam-soft)[
      #display(size: 24pt)[Animations]
      - Handwritten #ac[CSS] only: 17 `@keyframes`
      - Simulates early 2010s slideshow
      - Respects `prefers-reduced-motion`
      - 13 of 17 on `transform` + `opacity`
    ],
  )
]
#v(0.2em)
```css
@media (prefers-reduced-motion: no-preference) {
  .hint-arrow { animation: hint-bob 1.6s ease-in-out infinite; }
}
```

#speaker-note[
  Layout: the same header, nav and footer on every page, so users always know where they are. Content sits in `main.stack`, which spaces its children evenly. Base styles target phones and min-width queries add columns, such as `.grid--split` going two-column at 768px; the breakpoints follow the content: 40rem for the form, 56rem for job cards, 768px for the homepage. Padding uses `clamp()` so it scales smoothly.

  Motion: all animation lives in `animation.css`: a scrolling marquee, floating cards, a swaying arm cut-out, stickers being "placed", fly-ins and zooms. Everything except the marquee sits inside the no-preference media query, and the marquee is stopped in a reduce block, so anyone who turns on "reduce motion" in their OS gets a still, fully usable page, with smooth scrolling off too.

  13 of the 17 animations change only transform and opacity, which the browser animates without re-laying out the page. The other four animate clip-path, box-shadow, a border colour, or visibility.

  Demo: show the homepage at desktop and phone widths, and let the hero animation play.
]

== Accessibility

#by("Dang")

#let contrast(fg, bg, pair, ratio) = box(width: 100%, fill: bg, stroke: 2pt + ink, inset: (x: 12pt, y: 8pt), grid(
  columns: (auto, 1fr),
  align: (left + horizon, right + horizon),
  display(size: 34pt, fill: fg)[Aa], text(size: 16pt, fill: fg)[*#ratio : 1* \ #raw(pair)],
))
#text(size: 17pt)[By all accounts, every single text on our page *smashes* the _#ac[WCAG]_ #ac[AA] standard:]
#v(-0.3em)
#grid(
  columns: (1fr,) * 4,
  column-gutter: 14pt,
  contrast(ink, bg, "ink / bg", "16.4"),
  contrast(muted, bg, "muted / bg", "6.6"),
  contrast(blue-deep, bg, "blue-deep / bg", "6.2"),
  contrast(ink, blue, "ink / blue", "12.1"),
)
#v(0.4em)
#let a11y(label, code) = (display(size: 22pt, label), code)
#grid(
  columns: (auto, 1fr),
  column-gutter: 18pt,
  row-gutter: 12pt,
  align: (left + horizon, left),
  ..a11y[Landmarks][```html
  <section aria-labelledby="jobs-title">
    <h1 id="jobs-title">Open positions</h1>
  ```],
  ..a11y[Announced][```html
  <p class="form-errors" role="alert"><?= e($error) ?></p>
  <p class="lede" role="status"><?= count($jobs) ?> positions match …</p>
  ```],
  ..a11y[Language][```html
  <p class="quote" lang="<?= e($m['quote_lang']) ?>"><?= e($m['quote']) ?></p>
  ```],
)

#speaker-note[
  We checked every text colour against WCAG AA. Decorative images have empty alt text; the illustration has a real description.

  header, nav, main and labelled sections let screen-reader users jump around; aria-current marks the active nav link.

  Form errors use `role=alert` and the search count uses `role=status`, so both are read out when they appear. Form inputs have visible labels, and the login form uses autocomplete hints so password managers fill it in.

  About-page quotes are in Vietnamese, German and English, and each carries its own lang so it's pronounced correctly.

  This is the "accessible and inclusive" part of our G04 topic, applied to our own site.
]

= PHP & Database

#by("Doanh")

== From HTML to PHP

#by("Doanh")

#let part(name, what, fill: paper, height: auto, below: 6pt) = block(
  width: 100%,
  height: height,
  fill: fill,
  stroke: 2pt + ink,
  inset: (x: 12pt, y: 9pt),
  below: below,
  align(horizon)[#raw(name) #h(1fr) #text(size: 16pt, fill: muted, what)],
)

#let php-sample = ```php
<?php
$page_title   = 'Jobs';
$page_styles  = ['job.css'];
$current_page = 'jobs.php';
include 'header.inc';
include 'nav.inc';
?>
<main id="main" class="stack"> ... </main>
<?php include 'footer.inc'; ?>
```

#grid(
  columns: (1fr, 1.3fr),
  column-gutter: 28pt,
  row-gutter: 14pt,
  // The page-content box stretches so the stack matches the code block's height.
  layout(size => block(height: measure(block(width: size.width * 1.3, php-sample)).height)[
    #part("header.inc", "<head>, brand, slogan", fill: sand)
    #part("nav.inc", "links + aria-current", fill: blue-soft)
    #part("jobs.php", "page content", height: 1fr)
    #part("footer.inc", "footer", fill: sand, below: 0pt)
  ]),
  php-sample,

  text(size: 18pt)[Database and session pages share `functions.inc`: `db_connect()` · `e()`],
  text(size: 18pt)[About page: `SELECT * FROM about` replaces hard-coded cards],
)

#speaker-note[
  Markup that was copied onto every page now lives in includes. Each page sets a title, its stylesheets and the current page, then includes them; the nav uses `current_page` to mark the active link.

  `functions.inc` has `db_connect()`, the one place that opens the connection and sets utf8mb4, and `e()`, which wraps htmlspecialchars so everything printed into HTML is escaped.

  `settings.php` holds the connection details, with a switch for the DDEV container.

  The About page now loops over `SELECT * FROM about` instead of hard-coded cards.
]

#let key(label, fill) = box(
  fill: fill,
  stroke: 1pt + ink,
  inset: (x: 4pt, y: 2pt),
  baseline: 20%,
  text(size: 10pt, weight: "bold", label),
)
#let PK = key("PK", coral)
#let UQ = key("UQ", blue)
#let IDX = key("IDX", seafoam)
#let FK = key("FK", sand)
#let col(name, type, ..keys) = (raw(name), ac(size: 15pt, fill: muted, type), keys.pos().join(h(3pt)))
#let entity(name, note, fill, ..cols) = card(inset: 0pt)[
  #block(fill: fill, width: 100%, inset: (x: 12pt, y: 7pt), below: 0pt, stroke: (bottom: 2pt + ink))[
    #display(size: 22pt, name) #h(1fr) #text(size: 14pt, fill: muted, note)
  ]
  #show raw: set text(size: 13.5pt)
  #table(
    columns: (auto, 1fr, auto),
    stroke: (x, y) => if y > 0 { (top: 0.5pt + ink.lighten(75%)) },
    inset: (x: 10pt, y: 3pt),
    align: (left + horizon, left + horizon, right + horizon),
    ..cols.pos().flatten(),
  )
  #v(3pt)
]

== Database Schema: Jobs & Applications

#by("Minh")

#grid(
  columns: (0.95fr, 2.3cm, 1.25fr),
  entity(
    "jobs",
    "6 open roles",
    blue,
    col("job_ref", [CHAR(5)], PK),
    col("title", [VARCHAR(100)]),
    col("salary_min", [INT, AUD/yr]),
    col("salary_max", [INT, AUD/yr]),
    col("reports_to", [VARCHAR(100)]),
    col("description", [TEXT]),
    col("responsibilities", [TEXT, list]),
    col("essential_reqs", [TEXT, list]),
    col("preferable_reqs", [TEXT, list]),
  ),
  pad(top: 0.75cm, align(center, diagram(
    spacing: (2.2cm, 2.9cm),
    edge((0, 0), (0.5, 0), (0.5, 0.207), (1, 0.207), "<|-"),
    node((0.5, -0.15), text(size: 13pt, fill: muted)[foreign key]),
  ))),
  entity(
    "eoi",
    "applications",
    seafoam-soft,
    col("EOInumber", [INT, auto], PK),
    col("job_ref", [CHAR(5)], FK, IDX),
    col("first_name, last_name", [VARCHAR(20)], IDX),
    col("dob", [DATE]),
    col("gender", [ENUM, 4 options]),
    col("street, suburb", [VARCHAR(40)]),
    col("state", [ENUM, 8 states]),
    col("postcode", [CHAR(4)]),
    col("email, phone", [VARCHAR(255/12)]),
    col("skill_* × 5", [TINYINT(1) flags]),
    col("other_skills", [TEXT, optional]),
    col("status", [ENUM, 3 stages]),
    col("submitted_at", [TIMESTAMP]),
  ),
)
#let legend(badge, label) = box(grid(
  columns: 2,
  column-gutter: 6pt,
  align: horizon,
  badge, text(size: 17pt, fill: muted, label),
))
#align(center, stack(
  dir: ltr,
  spacing: 28pt,
  legend(PK, [primary key]),
  legend(UQ, [unique]),
  legend(FK, [foreign key]),
  legend(IDX, [indexed for manager filters]),
))

#speaker-note[
  These are the two tables the whole site revolves around. jobs holds the six roles; jobs.php and search.php list it, apply.php fills its job dropdown from it and process_eoi.php checks against it. eoi holds every application; process_eoi.php writes it and manage.php reads and updates it.

  One job has many EOIs, linked by `job_ref`, which is a real foreign key (`fk_eoi_job`). The database rejects an EOI for a job that doesn't exist, refuses to delete a job that still has EOIs (ON DELETE RESTRICT), and carries a renamed job ref through to its EOIs (ON UPDATE CASCADE). `process_eoi.php` still checks the job first so the applicant gets a friendly message; the foreign key is the backstop.

  Types do validation work: `job_ref` is exactly 5 characters and postcode exactly 4; gender, state and status are ENUMs, so the database rejects anything else even if PHP missed it. Each skill is a 0/1 flag.

  The two indexes match the manager page's filters: one on `job_ref`, and a composite one on (`last_name`, `first_name`).

  Responsibilities and requirements are stored one item per line; `job_list()` splits them into list items.
]

== Database Schema: Accounts & Content

#by("Doanh")

#grid(
  columns: (1fr, 1.15fr),
  gutter: 20pt,
  [
    #entity(
      "user",
      "manager logins",
      sand,
      col("user_id", [INT, auto], PK),
      col("username", [VARCHAR(50)], UQ),
      col("password_hash", [VARCHAR(255), bcrypt]),
      col("role", [ENUM admin/manager]),
      col("created_at", [TIMESTAMP]),
    )
    #v(0.3em)
    #card(fill: seafoam-soft)[
      #display(size: 20pt)[Design Decisions]
      #v(-0.4em)
      #set text(size: 18pt)
      #set list(spacing: 0.6em)
      - `utf8mb4_unicode_ci`: "nguyen" finds "Nguyễn"
      - `(last_name, first_name)`: leftmost prefix
      - `ENUM`, `UNSIGNED`, `DEFAULT` enforce rules
    ]
  ],
  entity(
    "about",
    "team page",
    pink-sand,
    col("member_id", [TINYINT, display order], PK),
    col("full_name", [VARCHAR(60)]),
    col("student_id", [CHAR(9)], UQ),
    col("part1_contribution", [TEXT]),
    col("part2_contribution", [TEXT, optional]),
    col("quote", [VARCHAR(255)]),
    col("quote_lang", [VARCHAR(5), e.g. vi]),
    col("quote_translation", [VARCHAR(255)]),
    col("translation_lang", [VARCHAR(5)]),
    col("dream_job, hometown", [VARCHAR(60)]),
    col("hobbies", [VARCHAR(120)]),
  ),
)

#speaker-note[
  user stores manager accounts. Usernames are unique and only the bcrypt hash of the password is stored, never the password; VARCHAR(255) leaves room if PHP's default algorithm changes. The seeded account is admin.

  about drives the About page: one row per member, with `member_id` doubling as the display order. Each quote and its translation carry their own language code, which the page writes into the HTML lang attribute so screen readers pronounce them correctly.

  Design decisions, the ones worth being asked about:

  Charset: utf8mb4, not MySQL's `utf8`, which is a 3-byte subset that can't store every character. The `utf8mb4_unicode_ci` collation compares case- and accent-insensitively, so a manager filtering on "nguyen" still finds "Nguyễn".

  Index order: the name index is (`last_name`, `first_name`) in that order. MySQL uses a composite index from its leftmost column, so it serves last-name and last-plus-first filters; a first-name-only filter can't use it as a normal lookup, which is fine at this size.


  Rules in the schema: ENUMs, UNSIGNED salaries, fixed CHAR lengths and DEFAULTs mean the database enforces the rules even if PHP missed one. `EOInumber` is AUTO_INCREMENT and PHP reads it back with `mysqli_insert_id()`.

  All tables are InnoDB, for transactions and row-level locking. eoi is also created on demand with CREATE TABLE IF NOT EXISTS the first time it is needed.
]

== Jobs and Search

#by("Minh")

#[
  #set text(size: 18pt)
  #align(center, flowchart(
    spacing: (18pt, 20pt),
    flow-node((0, 0), [`jobs.php`], fill: blue),
    flow-node((2, 0), [all jobs, \ by job number], fill: blue-soft),
    edge((0, 0), (2, 0), "-|>"),
    pause,
    flow-node((0, 1), [`search.php?q=`], fill: blue),
    flow-node((1, 1), [#ac[UTF]-8 check, \ ≤ 100 chars], fill: sand),
    flow-node((2, 1), [`LIKE` on 7 \ columns], fill: blue-soft),
    edge((0, 1), (1, 1), "-|>"),
    edge((1, 1), (2, 1), "-|>"),
    pause,
    flow-node((3, 0.5), [`job_card()` \ escapes fields], fill: seafoam-soft),
    flow-node((4, 0.5), [`apply.php` \ job pre-selected], fill: sand),
    edge((2, 0), (3, 0.5), "-|>"),
    edge((2, 1), (3, 0.5), "-|>"),
    edge((3, 0.5), (4, 0.5), "-|>"),
  ))
]
#v(0.2em)
#grid(
  columns: (1fr, 1fr),
  gutter: 20pt,
  [
    ```sql
    SELECT * FROM jobs
    WHERE job_ref LIKE ? OR title LIKE ?
       OR description LIKE ? OR ...
    ORDER BY RIGHT(job_ref, 2)
    ```
  ],
  [
    ```php
    <?php
    // Match "%" and "_" literally
    $pattern = '%'
        . addcslashes($query, '%_\\') . '%';
    ```
  ],
)

#speaker-note[
  Two ways in, one way out. `jobs.php` runs a single query for every job; `search.php` takes `?q=` from the URL. Search uses GET, so a results page can be bookmarked or shared.

  Before querying, search rejects input that isn't valid UTF-8, collapses runs of whitespace and caps the length at 100 characters. An empty search shows the prompt.

  The query is matched with LIKE against all seven text columns: ref, title, manager, description, responsibilities and both requirement lists. It's a prepared statement, which stops SQL injection, and the wildcards are escaped so a search for "%" doesn't match every job. Under our case-insensitive collation, "PYTHON" finds "Python".

  `ORDER BY RIGHT(job_ref, 2)` sorts by the number at the end of each ref (FED01, BED02, ...), so both pages list jobs in the same order.

  Both pages render through `job_card()` in `jobs.inc`, so results look identical. It escapes every field with `e()`, and `job_list()` turns the one-per-line text columns into ordered and unordered lists.

  Each card's "Apply for this role" button links to `apply.php?job_ref=FED01`, and the form pre-selects that job. The result count uses `role=status` so screen readers announce it, and if the database is down both pages show a friendly message instead of an error.
]

== Application Form → EOI

#by("Quang")

#[
  #set text(size: 19pt)
  #align(center, flowchart(
    spacing: (56pt, 40pt),
    flow-node((0, 0), [`apply.php` \ form], fill: sand),
    flow-node((1, 0), [`process_eoi.php` \ clean + validate], fill: seafoam-soft),
    edge((0, 0), (1, 0), "-|>", ac[POST]),
    pause,
    flow-node((2, 0), [job ref \ in `jobs`?], fill: blue),
    flow-node((3, 0), [`INSERT` \ into `eoi`], fill: blue),
    flow-node((3, 1), [confirmation \ + #ac[EOI] number], fill: seafoam-soft),
    edge((1, 0), (2, 0), "-|>", [valid]),
    edge((2, 0), (3, 0), "-|>", [yes]),
    edge((3, 0), (3, 1), "-|>"),
    pause,
    flow-node((1, 1), [session: errors \ + previous answers], fill: coral-soft),
    edge((1, 0), (1, 1), "-|>", text(fill: coral)[errors], label-side: left),
    edge((2, 0), (1, 1), "-|>", text(fill: coral)[no], label-side: left, bend: 30deg),
    edge((1, 1), (0, 0), "-|>", [redirect, \ pre-filled], label-side: left, bend: 30deg),
  ))
]

#v(0.2em)
#card(inset: (x: 14pt, y: 10pt))[
  #display(size: 22pt)[Server-side checks:]
  #v(-0.5em)
  #set text(size: 17pt)
  #grid(
    columns: (auto, 1fr, auto, 1fr),
    column-gutter: (12pt, 28pt, 12pt),
    row-gutter: 9pt,
    [*Job ref*], [3 letters + 2 digits, e.g. `FED01`], [*Name*], [letters only, up to 20 characters],

    [*Date of birth*], [valid date, aged 15–80], [*Postcode*], [first digit fits the state (#ac[VIC]: 3 or 8)],

    [*Phone*], [8–12 digits], [*Skills*], [at least one ticked],
  )
]

#speaker-note[
  The browser's checks can be bypassed, so `process_eoi.php` re-checks every field. Opening it directly without a POST redirects to the form.

  Rules: job ref is three letters and two digits and must exist in jobs; names up to 20 characters, letters with single spaces, hyphens or apostrophes; DOB a real dd/mm/yyyy date, aged 15 to 80; postcode's first digit must match the state (VIC is 3 or 8); phone 8 to 12 digits; valid email; at least one skill.

  It reports every error in one pass. On error, the errors and the applicant's answers go into the session and the form comes back pre-filled.

  On success a prepared INSERT saves the EOI and the applicant sees their EOI number. A database failure shows a friendly message.
]

== Manager Login

#by("Dang")

#[
  #set text(size: 19pt)
  #align(center, flowchart(
    spacing: (64pt, 26pt),
    flow-node((0, 0), [`login.php` \ form], fill: sand),
    flow-node((1, 0), [`password_verify` \ passes?], fill: blue),
    edge((0, 0), (1, 0), "-|>", ac[POST]),
    pause,
    flow-node((2, 0), [new \ session #ac[ID]], fill: seafoam-soft),
    flow-node((3, 0), [`manage.php`], fill: seafoam-soft),
    edge((1, 0), (2, 0), "-|>", [yes]),
    edge((2, 0), (3, 0), "-|>"),
    pause,
    flow-node((1, 1), [return error], fill: coral-soft),
    edge((1, 0), (1, 1), "-|>", text(fill: coral)[no], label-side: right),
    edge((1, 1), (0, 0), "-|>", bend: 25deg),
  ))
]
#v(0.2em)
#grid(
  columns: (1fr, 1.3fr),
  gutter: 28pt,
  [
    #set text(size: 19pt)
    #set list(spacing: 0.7em)
    - `HttpOnly`, `SameSite=Strict` cookie
    - #ac[CSRF] token on every manager form
    - `require_login()` guards `manage.php`
  ],
  [
    ```php
    <?php
    $token = $_POST['csrf_token'] ?? '';
    return is_string($token)
        && hash_equals(csrf_token(), $token);
    ```
  ],
)

#speaker-note[
  Passwords are stored only as bcrypt hashes and checked with `password_verify`. An unknown user and a wrong password get the same message, so usernames can't be probed.

  `session_regenerate_id(true)` on login prevents session fixation. The cookie is HttpOnly, so JavaScript can't read it, and SameSite=Strict.

  Every manager form (login, logout, status, delete) carries a random 32-byte token from the session, compared with `hash_equals` to avoid timing leaks. Logout is POST-only with a token, so another site can't log you out with a link.

  `require_login()` at the top of `manage.php` redirects anyone who is signed out.
]

== Managing EOIs

#by("Dang")

#grid(
  columns: (1fr, 1.5fr),
  gutter: 28pt,
  [
    - Filter by job ref and name
    - Sort from a fixed whitelist
    - Status: New → Current → Final
    - Delete by job, with confirmation
    - Post/Redirect/Get after every change
  ],
  [
    ```php
    <?php
    const SORT_OPTIONS = [
        'eoi'    => ['EOI number', 'EOInumber'],
        'status' => ['Status', 'status, EOInumber'],
        // ...
    ];

    foreach (['job_ref', 'first_name', 'last_name']
             as $column) {
        if ($filters[$column] !== '') {
            $where[] = "$column = ?";
            $params[] = $filters[$column];
        }
    }
    ```
  ],
)

#speaker-note[
  The manager can filter by job reference, first name and last name in any combination. The WHERE clause is built from only the filters that are set, but every value still goes through a placeholder.

  Sort options come from a fixed list in the code, never straight from the URL, because column names can't be bound as parameters.

  Status updates are checked against the allowed values. Deleting all EOIs for a job first shows a confirmation with the count.

  After every change we redirect with a flash message (Post/Redirect/Get), so refreshing never repeats an action.
]

== Security Mitigations

#by("Dang")

#let th(it) = display(size: 19pt, upper(it))
#[
  #set text(size: 19pt)
  #show raw: set text(size: 14pt)
  #table(
    columns: (1fr, 2.5fr, 1.1fr),
    stroke: (x, y) => (bottom: 1.5pt + ink),
    fill: (x, y) => if y == 0 { coral } else if calc.even(y) { sand },
    inset: (x: 12pt, y: 8pt),
    align: horizon,
    table.header(th[Threat], th[Defence], th[Where]),
    [#ac[SQL] Injection], [Prepared statements for all user input], [all pages],
    [#ac[XSS]], [`e()` escapes user values in #ac[HTML]], [`functions.inc`],
    [#ac[CSRF]], [Session token, checked with `hash_equals`], [`auth.inc`],
    [Session Hijack], [New #ac[ID] on login; `HttpOnly`, `SameSite=Strict`], [`login.php`, `functions.inc`],
    [Password Leak], [Only bcrypt hashes stored], [`user` table],
    [Bad Input], [Server-side validation + `ENUM`s + foreign key], [`process_eoi.php`],
    [Repeated Actions], [Post/Redirect/Get + flash message], [`manage.php`],
  )
]

#speaker-note[
  A one-slide summary of the PHP section, mapped to the common web attacks.

  Every query that includes user input is a prepared statement.

  Every value from the user or the database that is printed into HTML goes through `e()`, which is `htmlspecialchars`.

  Manager forms carry a CSRF token; the session cookie is HttpOnly and SameSite=Strict, and the session ID changes on login.

  Passwords are bcrypt hashes. Input is validated on the server, and the database's ENUMs and CHAR lengths are a second line of defence.

  Manager actions redirect after the POST, so refreshing never repeats an update or a delete.
]

#focus-slide(background: blue-deep)[
  #by("Dang")
  #display(size: 64pt)[Fin.]
  #v(-0.6em)
  #text(size: 26pt)[Thanks for listening. Questions?]
]
