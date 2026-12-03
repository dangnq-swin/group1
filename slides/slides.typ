// Build from the repo root so images and the bundled font resolve:
//   typst compile --root . --font-path slides/fonts slides/slides.typ
// Speaker notes beside each slide (for a single screen):
//   typst compile --root . --font-path slides/fonts --input notes=true slides/slides.typ slides/slides-notes.pdf
// Speaker notes for pdfpc (dual screen):
//   typst eval --root . --font-path slides/fonts --in slides/slides.typ 'query(<pdfpc-file>).first().value' > slides/slides.pdfpc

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

#let display = text.with(font: "Truculenta", weight: 700, tracking: -0.03em)

// Hard offset shadow, same as --shadow-block on the site.
#let card(fill: paper, inset: 14pt, body) = block(breakable: false, inset: (right: 6pt, bottom: 6pt), layout(size => {
  let face = block(fill: fill, stroke: 2pt + ink, radius: 4pt, inset: inset, clip: true, width: size.width - 6pt, body)
  place(dx: 6pt, dy: 6pt, block(fill: ink, radius: 4pt, width: size.width - 6pt, height: measure(face).height))
  face
}))

#let by(name) = place(top + right, dy: -2.05em, dx: -1.4cm, box(
  fill: seafoam-soft,
  stroke: 1.5pt + ink,
  radius: 99pt,
  inset: (x: 10pt, y: 5pt),
  text(size: 14pt)[Presenter: *#name*],
))

#let section-slide(config: (:), body) = touying-slide-wrapper(self => {
  self = utils.merge-dicts(self, config-page(fill: blue, header: none, footer: none), config)
  touying-slide(
    self: self,
    setting: it => align(horizon, it),
    [
      #display(size: 56pt, utils.display-current-heading(level: 1))
      #v(-0.6em)
      #text(size: 24pt, fill: blue-deep, body)
    ],
  )
})

#show: simple-theme.with(
  aspect-ratio: "16-9",
  header: none,
  header-right: box(image("/slides/images/swinburne-logo-small.svg", height: 1cm)),
  footer: text(fill: muted)[Core Technology · COS10026],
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
    show-notes-on-second-screen: if sys.inputs.at("notes", default: "false") == "true" { right },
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
  radius: 4pt,
  stroke: 1.5pt + ink,
  width: 100%,
)

#let flow-node(pos, body, fill: paper, name: none) = node(
  pos,
  text(size: 20pt, body),
  fill: fill,
  stroke: 2pt + ink,
  corner-radius: 4pt,
  inset: 12pt,
  name: name,
)

#title-slide[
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

== Meet the Team

#grid(
  columns: (1fr, 1fr),
  gutter: 18pt,
  card[*Phan Cong Minh* \ #text(size: 19pt, fill: muted)[Jobs table + job search]],
  card[*Nguyen Quang Dang* \ #text(size: 19pt, fill: muted)[Project lead · manager login + dashboard]],

  card[*Pham Trong Quang* \ #text(size: 19pt, fill: muted)[Application form + server-side processing]],
  card[*Le Man Doanh* \ #text(size: 19pt, fill: muted)[PHP includes + database-driven About page]],
)

#speaker-note[
  Each person introduces themselves in one line, covering both parts:

  Minh did the About page in Part 1 and the jobs table plus search in Part 2.

  Dang did the homepage and its CSS graphics in Part 1, then led Part 2 and built login and `manage.php`.

  Quang did the application form in Part 1 and its server-side processing in Part 2.

  Doanh did the jobs page in Part 1, then converted the site to PHP includes and moved the About page into the database.
]

== Assignment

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
    - 4 pages in HTML5 + CSS
    - Client-side validation only
    - No frameworks
  ],
  card(fill: seafoam-soft)[
    *Part 2: Dynamic Back End*
    - Converted to PHP + MySQL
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

#set text(size: 18pt)
#align(center + horizon, diagram(
  spacing: (40pt, 38pt),
  edge-stroke: 2pt + ink,
  mark-scale: 70%,
  flow-node((0, 0), [`index.php`], fill: sand),
  flow-node((1, 0), [`jobs.php`], fill: blue),
  flow-node((2, 0), [`apply.php`], fill: seafoam-soft),
  flow-node((3, 0), [`about.php`], fill: sand),
  flow-node((1, 1), [`search.php`], fill: blue),
  flow-node((2, 1), [`process_eoi.php`], fill: seafoam-soft),
  flow-node((0, 2), [`login.php`]),
  flow-node((1, 2), [`manage.php`]),
  flow-node((2, 2), [`logout.php`]),
  edge((1, 0), (1, 1), "-|>"),
  edge((2, 0), (2, 1), "-|>", [POST], label-side: right),
  edge((0, 2), (1, 2), "-|>"),
  edge((1, 2), (2, 2), "-|>"),
  node(enclose: ((0, 2), (2, 2)), stroke: (paint: muted, dash: "dashed"), inset: 12pt, corner-radius: 6pt),
  node((3, 2), text(fill: muted)[manager only]),
))

#speaker-note[
  Top row: the four public pages in the nav. Jobs links to `search.php` for keyword search; `apply.php` posts to `process_eoi.php`.

  Bottom row: the manager area. `manage.php` redirects to `login.php` when you're signed out, and `logout.php` only accepts a POST.

  Every page shares `header.inc`, `nav.inc` and `footer.inc`; pages that use the database or session also load `functions.inc`.

  Demo: switch to the browser and walk through the live homepage. Core Technology is our G04 company, selling learning platforms to schools and universities. Behind the jokes, it sells bespoke, WCAG-compliant platforms that work for every student.
]

= Design & Layout

== Palette: Inspired by Fender

#let swatch(c, name, hex, fender: none) = stack(
  spacing: 6pt,
  box(width: 100%, height: 2.1cm, fill: c, stroke: 2pt + ink, radius: 4pt),
  text(size: 18pt, weight: "bold", name),
  text(size: 19pt, fill: muted, raw(hex)),
  if fender != none { text(size: 16pt, fill: blue-deep, fender) },
)
#grid(
  columns: (1fr,) * 6,
  column-gutter: 14pt,
  row-gutter: 22pt,
  swatch(bg, "Cream", "#FAF6EE", fender: "Olympic White"),
  swatch(pink-sand, "Pink sand", "#F7EEED"),
  swatch(sand, "Sand", "#F0E6D3"),
  swatch(coral, "Coral", "#FF6B4A", fender: "Tahitian Coral"),
  swatch(muted, "Muted", "#5C5750"),
  swatch(ink, "Ink", "#1A1815"),

  swatch(blue-soft, "Blue soft", "#E6EFF9"),
  swatch(blue, "Pastel blue", "#BFD8F0", fender: "Sonic Blue"),
  swatch(blue-deep, "Deep blue", "#2E5F8F"),
  swatch(seafoam-soft, "Seafoam soft", "#DFF5E9"),
  swatch(seafoam, "Seafoam", "#8FE3C0", fender: "Seafoam Green"),
  swatch(seafoam-deep, "Seafoam deep", "#00785C"),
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

#grid(
  columns: (1fr, 1fr),
  gutter: 18pt,
  card(fill: sand)[
    #display(size: 24pt)[Anti Dashboards]
    #v(-0.4em)
    #text(size: 18pt)[No tiny low contrast texts, no
      eyebrows texts before every headings,
      no gradient backgrounds.
    ]
  ],
  card(fill: blue-soft)[
    #display(size: 24pt)[Anti Inter]
    #v(-0.4em)
    #text(
      size: 18pt,
    )[#display[Truculenta] + Alegreya Sans.
      This combination was settled after roughly
      4 hours of research + countless more hours kerning.
    ]
  ],

  card(fill: pink-sand)[
    #display(size: 24pt)[Anti Corporate]
    #v(-0.4em)
    #text(size: 18pt)[Hand-drawn arrows, an arm cut-out, stickers à la Neo Brutalism.]
  ],
  card(fill: seafoam-soft)[
    #display(size: 24pt)[Anti Thoughtlessness]
    #v(-0.4em)
    #text(size: 18pt)[We keep it simple stupid.]
  ],
)

#speaker-note[
  A lot of sites now look AI-generated: white or grey backgrounds, purple-to-blue gradients, Inter everywhere, rounded glassy cards and emoji icons. We designed against it.

  Warm: the background is cream with a subtle paper-grain SVG, and text is a warm near-black (`#1A1815`).

  Typography: Truculenta for every heading at weight 700 with -0.03em letter spacing, Alegreya Sans for body text, and small uppercase labels with wide letter spacing. Both fonts are self-hosted WOFF2 files, so there's no request to Google Fonts.

  Playful: hand-drawn arrow SVGs point to the next section, an arm cut-out "places" stickers on the homepage, and the `--shadow-block` hard shadow (`8px 8px 0`) makes panels look like printed cards. It goes on static blocks only, so it never reads as clickable.

  Cohesive: the same tokens, shadow and borders everywhere, so every page feels like the same product. These slides use the same palette and fonts.
]

== Layout & Motions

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
    - Handwritten CSS only: 17 `@keyframes`
    - Simulates early 2010s slideshow
    - Respects `prefers-reduced-motion`
    - 13 of 17 on `transform` + `opacity`
  ],
)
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

== Accessibility & Inclusion

- WCAG AA contrast: ≥ 4.5 : 1
- Landmarks labelled with `aria-labelledby`
- Errors and results announced: `role="alert"`, `role="status"`
- `lang` on every translated quote
- Inclusive form: 4 gender options, names in any script

#speaker-note[
  We checked every text colour against WCAG AA. Decorative images have empty alt text; the illustration has a real description.

  header, nav, main and labelled sections let screen-reader users jump around; aria-current marks the active nav link.

  Form errors use `role=alert` and the search count uses `role=status`, so both are read out when they appear. Form inputs have visible labels, and the login form uses autocomplete hints so password managers fill it in.

  About-page quotes are in Vietnamese, German and English, and each carries its own lang so it's pronounced correctly.

  The application form offers female, male, non-binary and prefer not to say, and name validation accepts letters from any script, so Nguyễn and Ø'Brien both pass.

  This is the "accessible and inclusive" part of our G04 topic, applied to our own site.
]

= PHP & Database

== From HTML to PHP

#by("Doanh")

#let part(name, what, fill: paper, height: auto, below: 6pt) = block(
  width: 100%,
  height: height,
  fill: fill,
  stroke: 2pt + ink,
  radius: 4pt,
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

// The page-content box stretches so the stack matches the code block's height.
#layout(size => {
  let gutter = 28pt
  let code-height = measure(block(width: (size.width - gutter) * 1.3 / 2.3, php-sample)).height
  grid(
    columns: (1fr, 1.3fr),
    column-gutter: gutter,
    row-gutter: 14pt,
    block(height: code-height)[
      #part("header.inc", "<head>, brand, slogan", fill: sand)
      #part("nav.inc", "links + aria-current", fill: blue-soft)
      #part("jobs.php", "page content", height: 1fr)
      #part("footer.inc", "footer", fill: sand, below: 0pt)
    ],
    php-sample,

    text(size: 18pt)[Database and session pages share `functions.inc`: `db_connect()` · `e()`],
    text(size: 18pt)[About page: `SELECT * FROM about` replaces hard-coded cards],
  )
})

#speaker-note[
  Markup that was copied onto every page now lives in includes. Each page sets a title, its stylesheets and the current page, then includes them; the nav uses `current_page` to mark the active link.

  `functions.inc` has `db_connect()`, the one place that opens the connection and sets utf8mb4, and `e()`, which wraps htmlspecialchars so everything printed into HTML is escaped.

  `settings.php` holds the connection details, with a switch for the DDEV container.

  The About page now loops over `SELECT * FROM about` instead of hard-coded cards.
]

#let key(label, fill) = box(
  fill: fill,
  stroke: 1pt + ink,
  radius: 3pt,
  inset: (x: 4pt, y: 2pt),
  baseline: 20%,
  text(size: 10pt, weight: "bold", label),
)
#let PK = key("PK", coral)
#let UQ = key("UQ", blue)
#let IDX = key("IDX", seafoam)
#let FK = key("FK", sand)
#let col(name, type, ..keys) = (raw(name), text(size: 15pt, fill: muted, type), keys.pos().join(h(3pt)))
#let entity(name, note, fill, ..cols) = card(inset: 0pt)[
  #block(fill: fill, width: 100%, inset: (x: 12pt, y: 7pt), below: 0pt, stroke: (bottom: 2pt + ink))[
    #display(size: 22pt, name) #h(1fr) #text(size: 14pt, fill: muted, note)
  ]
  #set text(size: 13pt)
  #show raw: set text(size: 12.5pt)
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
    edge-stroke: 2pt + ink,
    mark-scale: 70%,
    edge((0, 0), (0.5, 0), (0.5, 0.207), (1, 0.207), "<|-", corner-radius: 4pt),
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
      #set text(size: 15pt)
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
  #set text(size: 15pt)
  #align(center, diagram(
    spacing: (18pt, 20pt),
    edge-stroke: 2pt + ink,
    mark-scale: 70%,
    flow-node((0, 0), [`jobs.php`], fill: blue),
    flow-node((2, 0), [all jobs, \ by job number], fill: blue-soft),
    flow-node((0, 1), [`search.php?q=`], fill: blue),
    flow-node((1, 1), [UTF-8 check, \ ≤ 100 chars], fill: sand),
    flow-node((2, 1), [`LIKE` on 7 \ columns], fill: blue-soft),
    flow-node((3, 0.5), [`job_card()` \ escapes fields], fill: seafoam-soft),
    flow-node((4, 0.5), [`apply.php` \ job pre-selected], fill: sand),
    edge((0, 0), (2, 0), "-|>"),
    edge((0, 1), (1, 1), "-|>"),
    edge((1, 1), (2, 1), "-|>"),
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
  #set text(size: 17pt)
  #align(center, diagram(
    spacing: (56pt, 40pt),
    edge-stroke: 2pt + ink,
    mark-scale: 70%,
    flow-node((0, 0), [`apply.php` \ form], fill: sand),
    flow-node((1, 0), [`process_eoi.php` \ clean + validate], fill: seafoam-soft),
    flow-node((2, 0), [job ref \ in `jobs`?], fill: blue),
    flow-node((3, 0), [`INSERT` \ into `eoi`], fill: blue),
    flow-node((3, 1), [confirmation \ + EOI number], fill: seafoam-soft),
    flow-node((1, 1), [session: errors \ + previous answers], fill: rgb("#FFE1D9")),
    edge((0, 0), (1, 0), "-|>", [POST]),
    edge((1, 0), (2, 0), "-|>", [valid]),
    edge((2, 0), (3, 0), "-|>", [yes]),
    edge((3, 0), (3, 1), "-|>"),
    edge((1, 0), (1, 1), "-|>", text(fill: coral)[errors], label-side: left),
    edge((2, 0), (1, 1), "-|>", text(fill: coral)[no], label-side: left),
    edge((1, 1), (0, 0), "-|>", [redirect, \ pre-filled], label-side: left, bend: 30deg),
  ))
]

#v(0.3em)
#align(center, text(size: 19pt, fill: muted)[
  Job ref `XXX00` · age 15–80 · postcode matches state · phone 8–12 digits · ≥ 1 skill
])

#speaker-note[
  The browser's checks can be bypassed, so `process_eoi.php` re-checks every field. Opening it directly without a POST redirects to the form.

  Rules: job ref is three letters and two digits and must exist in jobs; names up to 20 characters, letters with single spaces, hyphens or apostrophes; DOB a real dd/mm/yyyy date, aged 15 to 80; postcode's first digit must match the state (VIC is 3 or 8); phone 8 to 12 digits; valid email; at least one skill.

  It reports every error in one pass. On error, the errors and the applicant's answers go into the session and the form comes back pre-filled.

  On success a prepared INSERT saves the EOI and the applicant sees their EOI number. A database failure shows a friendly message.
]

== Manager Login

#by("Dang")

#[
  #set text(size: 16pt)
  #align(center, diagram(
    spacing: (64pt, 26pt),
    edge-stroke: 2pt + ink,
    mark-scale: 70%,
    flow-node((0, 0), [`login.php` \ form], fill: sand),
    flow-node((1, 0), [`password_verify` \ passes?], fill: blue),
    flow-node((2, 0), [new \ session ID], fill: seafoam-soft),
    flow-node((3, 0), [`manage.php`], fill: seafoam-soft),
    flow-node((1, 1), [same error for wrong \ user or password], fill: rgb("#FFE1D9")),
    edge((0, 0), (1, 0), "-|>", [POST], label-sep: 8pt),
    edge((1, 0), (2, 0), "-|>", [yes], label-sep: 8pt),
    edge((2, 0), (3, 0), "-|>"),
    edge((1, 0), (1, 1), "-|>", text(fill: coral)[no], label-side: right, label-sep: 8pt),
    edge((1, 1), (0, 0), "-|>", bend: 25deg),
  ))
]
#v(0.2em)
#grid(
  columns: (1fr, 1.3fr),
  gutter: 28pt,
  [
    - `HttpOnly`, `SameSite=Strict` cookie
    - CSRF token on every manager form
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

#let th(it) = display(size: 19pt, fill: ink, upper(it))
#show table: it => {
  set text(size: 19pt)
  show raw: set text(size: 14pt)
  it
}
#table(
  columns: (1fr, 2.5fr, 1.1fr),
  stroke: (x, y) => (bottom: 1.5pt + ink),
  fill: (x, y) => if y == 0 { coral } else if calc.even(y) { sand },
  inset: (x: 12pt, y: 8pt),
  align: horizon,
  table.header(th[Threat], th[Defence], th[Where]),
  [SQL injection], [Prepared statements for all user input], [all pages],
  [XSS], [`e()` escapes user values in HTML], [`functions.inc`],
  [CSRF], [Session token, checked with `hash_equals`], [`auth.inc`],
  [Session hijack], [New ID on login; `HttpOnly`, `SameSite=Strict`], [`login.php`, `functions.inc`],
  [Password leak], [Only bcrypt hashes stored], [`user` table],
  [Bad input], [Server-side validation + `ENUM`s + foreign key], [`process_eoi.php`],
  [Repeated actions], [Post/Redirect/Get + flash message], [`manage.php`],
)

#speaker-note[
  A one-slide summary of the PHP section, mapped to the common web attacks.

  Every query that includes user input is a prepared statement.

  Every value from the user or the database that is printed into HTML goes through `e()`, which is `htmlspecialchars`.

  Manager forms carry a CSRF token; the session cookie is HttpOnly and SameSite=Strict, and the session ID changes on login.

  Passwords are bcrypt hashes. Input is validated on the server, and the database's ENUMs and CHAR lengths are a second line of defence.

  Manager actions redirect after the POST, so refreshing never repeats an update or a delete.
]

#focus-slide(background: blue-deep)[
  #display(size: 64pt)[Fin.]
  #v(-0.6em)
  #text(size: 26pt)[Thanks for listening. Questions?]
]
