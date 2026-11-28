<?php
$page_title   = 'About';
$page_styles  = [];
$current_page = 'about.php';
$show_acknowledgement = false; // shown inside <main> on this page
ob_start(); ?>
  <!-- Embedded CSS: rules that only apply to the About page.
       Colours come from the shared palette in styles.css (var(--...)),
       and a few use hex codes directly (as the brief asks). -->
  <style>
    /* ===== 1. PAGE BASICS ===== */

    /* Khoang trang cua header */
    [id] {
      scroll-margin-top: 5rem;
    }

    /* Intro paragraph under the h1 */
    .about .lead {
      color: #5C5750;
      font-size: 1.3rem;
    }

    /* 2 cot */
    @media (min-width: 48rem) {
      .about .grid--2 {
        grid-template-columns: 1fr 1fr;
      }

      .about .grid--split {
        grid-template-columns: 1.15fr 0.85fr;
        align-items: start;
      }
    }

    /* ===== 2. "ON THIS PAGE" LINKS ===== */

    .toc {
      display: flex;
      flex-wrap: wrap;
      gap: 0.6rem;
      margin-top: 1.2rem;
    }

    .toc a {
      padding: 0.25rem 0.9rem;
      border: 2px solid #1A1815;
      background: #FAF6EE;
      box-shadow: 3px 3px 0 #1A1815;
      color: #1A1815;
      font-size: 0.85rem;
      font-weight: 600;
      text-decoration: none;
      transition: background-color 0.15s ease, transform 0.12s ease;
    }

    .toc a:hover,
    .toc a:focus-visible {
      background: #8FE3C0;
    }

    /* ===== 3. MEMBER CARDS ===== */

    .members-grid {
      margin-top: 1rem;
    }

    .member {
      padding: clamp(1rem, 2.5vw, 1.4rem);
      border: 2px solid #1A1815;
      background: #FAF6EE;
      box-shadow: 8px 8px 0 #1A1815;
      transition: transform 0.15s ease, box-shadow 0.15s ease, background-color 0.15s ease;
    }

    /* Ten + ma sinh vien cung 1 hang */
    .member h3 {
      display: flex;
      flex-wrap: wrap;
      align-items: center;
      gap: 0.3rem 0.7rem;
      font-size: 1.5rem;
    }

    /* Styled student ID: seafoam badge, mono font, spaced digits */
    .student-id {
      padding: 0.05rem 0.55rem;
      border: 2px solid #1A1815;
      background: #8FE3C0;
      color: #1A1815;
      font-family: ui-monospace, "Courier New", monospace;
      font-size: 0.8rem;
      font-weight: 700;
      letter-spacing: 0.12em;
    }

    /* Hieu ung cua card khi duoc chon */
    .member:target {
      background: #DFF5E9;
    }

    /* Hieu ung cua blockquote ben trong card */
    .member blockquote {
      display: block;
      margin: 0.8rem 0 0;
      padding: 0 0 0 1rem;
      border: 0;
      border-left: 4px solid #FF6B4A;
      box-shadow: none;
      background: transparent;
    }

    .quote {
      margin: 0;
      font-style: italic;
      font-weight: 500;
    }

    .quote-trans {
      margin: 0.2rem 0 0;
      color: #5C5750;
      font-size: 0.85rem;
    }

    /* ===== 4. MISSION + VISION ===== */

    .mv-intro {
      margin-bottom: 1.5rem;
      max-width: 70ch;
    }

    .mv-card {
      padding: clamp(1rem, 2.5vw, 1.5rem);
      border: 2px solid #1A1815;
      box-shadow: 8px 8px 0 #1A1815;
    }

    .mv-card--mission {
      background: #DFF5E9;
    }

    .mv-card--vision {
      background: #E6EFF9;
    }

    .mv-card h3 {
      font-size: 1.7rem;
    }

    .note {
      color: #5C5750;
    }

    /* bam de mo rong */
    .mission-item summary {
      padding: 0.4rem 0;
      cursor: pointer;
      list-style: none;
    }

    .mission-item summary::-webkit-details-marker {
      display: none;
    }

    .mission-item summary h4 {
      display: inline;
      margin: 0;
      font-size: 1.15rem;
    }

    .mission-item summary::before {
      content: "+";
      margin-right: 0.45rem;
      color: #00785C;
      font-weight: 700;
    }

    .mission-item[open] summary::before {
      content: "\2212";
    }

    .mission-item summary:hover h4 {
      color: #00785C;
    }

    .mission-item summary:focus-visible {
      outline: 3px solid #2E5F8F;
      outline-offset: 3px;
    }

    .mission-item p {
      margin: 0.2rem 0 0.8rem 0.3rem;
      padding-left: 1rem;
      border-left: 3px solid #1A1815;
    }

    /* ===== 5. TEAM INFO + BORDERED FIGURE ===== */

    .facts {
      margin: 0;
    }

    .facts>div {
      padding: 0.6rem 0;
      border-bottom: 1px dotted #5C5750;
    }

    .facts dt {
      display: inline;
      margin-right: 0.35rem;
      font-weight: 700;
    }

    .facts dd {
      display: inline;
      margin: 0;
    }

    .facts ul {
      margin: 0.4rem 0 0;
      padding-left: 1.4rem;
      list-style: circle;
    }

    /* Duong vien */
    .about figure.photo {
      padding: 0.75rem;
      border: 2px solid #1A1815;
      background: #FFFFFF;
      box-shadow: 8px 8px 0 #1A1815;
      transition: transform 0.2s ease;
    }

    .about figure.photo .media {
      display: grid;
      place-items: center;
      background: #F0E6D3;
      border: 1px dashed #5C5750;
      color: #5C5750;
      font-size: 0.8rem;
      letter-spacing: 0.1em;
      text-align: center;
      text-transform: uppercase;
    }

    /* Thay anh vao van co vien */
    .about figure.photo img {
      border: 0;
      box-shadow: none;
    }

    /* ===== 6. FUN FACTS TABLE ===== */

    /* Cuon tren dien thoai */
    .table-wrap {
      overflow-x: auto;
      padding: 0 10px 10px 0;
    }

    .table-wrap:focus-visible {
      outline: 3px solid #2E5F8F;
      outline-offset: 3px;
    }

    .about caption {
      padding-bottom: 0.6rem;
      text-align: left;
      color: #2E5F8F;
      font-family: "Truculenta", Georgia, serif;
      font-weight: 700;
    }

    .about tbody th a {
      font-weight: 700;
    }

    /* Hieu ung khi di chuyen chuot */
    .about tbody tr {
      transition: background-color 0.15s ease;
    }

    .about tbody tr:hover {
      background: #DFF5E9;
    }

    /* ===== 7. ACKNOWLEDGEMENT (card style comes from styles.css) ===== */

    .country-acknowledgement h2 {
      margin-bottom: 0.4rem;
      font-size: 1.5rem;
    }

    .country-acknowledgement p+p {
      margin-top: 0.7rem;
    }

    /* ===== 8. SIMPLE MOTION (switched off for people who prefer reduced motion) ===== */

    @keyframes about-rise {
      from {
        opacity: 0;
        transform: translateY(1.5rem);
      }

      to {
        opacity: 1;
        transform: none;
      }
    }

    @media (prefers-reduced-motion: no-preference) {

      /* Hieu ung 1 */
      .about>* {
        animation: about-rise 0.6s ease-out both;
      }

      /* Hieu ung 2 */
      .toc a:hover,
      .toc a:focus-visible {
        transform: translateY(-2px);
      }

      /* Hieu ung 3 */
      .member:hover,
      .mv-card:hover {
        transform: translate(-3px, -3px);
        box-shadow: 11px 11px 0 #1A1815;
      }

      .mv-card {
        transition: transform 0.15s ease, box-shadow 0.15s ease;
      }

      /* Hieu ung 4 */
      .about figure.photo:hover {
        transform: rotate(-1deg);
      }
    }
  </style>
<?php $page_head = ob_get_clean(); ?>
<?php include 'header.inc'; ?>
<?php include 'nav.inc'; ?>

<main id="main" class="stack about">

  <!-- 1. Intro + on-this-page links -->
  <section class="about-hero" aria-labelledby="about-title">
    <h1 id="about-title">Core Technology - COS10026 Web Technology</h1>
    <!-- Inline CSS example -->
    <p class="lead" style="max-width: 60ch;">
      This is a group project for the COS10026 Web Technology course at Swinburne University of Technology. The team
      has built a simple website to demonstrate their skills in HTML, CSS, and accessibility best practices.
    </p>
    <nav class="toc" aria-label="On this page">
      <a href="#members">Who we are</a>
      <a href="#mission">Mission &amp; vision</a>
      <a href="#team">The team</a>
      <a href="#fun-facts">Fun facts</a>
    </nav>
  </section>

  <!-- 2. Acknowledgement of Country -->
  <aside class="country-acknowledgement" aria-labelledby="ack-title">
    <h2 id="ack-title">Acknowledgement of Country</h2>
    <p>We respectfully acknowledge the Wurundjeri Woi-wurrung People of the Kulin Nation, who are the Traditional
      Owners of the lands on which our operations are based in Melbourne's east, and pay our respects to their Elders
      past, present, and emerging. We are honoured to recognise our connection to Wurundjeri Country, history,
      culture, and spirituality, and strive to ensure that we create digital learning tools in a manner that respects
      and honours Aboriginal and Torres Strait Islander peoples across Australia..</p>
  </aside>

  <!-- 3. Members -->
  <section id="members" aria-labelledby="members-title">
    <h2 id="members-title">Who we are and what we built</h2>
    <div class="grid grid--2 members-grid">

      <article class="member" id="member-1">
        <h3>Phan Cong Minh <span class="student-id">106400525</span></h3>
        <p><strong>Contributions:</strong> Designed and coded the about.html page.</p>
        <blockquote>
          <p class="quote" lang="vi">Khong co viec gi kho, chi so khong co ChatGPT.</p>
          <p class="quote-trans"> — Phan Cong Minh — </p>
        </blockquote>
      </article>

      <article class="member" id="member-2">
        <h3>Nguyen Quang Dang <span class="student-id">104123457</span></h3>
        <p><strong>Contributions:</strong> designed and coded the index.html page, including the background graphics
          using
          CSS and homepage effects.</p>
        <blockquote>
          <p class="quote" lang="de">Das ist mir Wurst.</p>
          <p class="quote-trans">— That is only sausage for me.</p>
        </blockquote>
      </article>

      <article class="member" id="member-3">
        <h3>Pham Trong Quang <span class="student-id">104699004/span></h3>
        <p><strong>Contributions:</strong> Designed and coded the apply.html page.</p>
        <blockquote>
          <p class="quote" lang="la">Money buys everything, but you can still have money without having it all.</p>
          <p class="quote-trans">- Pham Trong Quang -</p>
          </p>
        </blockquote>
      </article>

      <article class="member" id="member-4">
        <h3>Le Man Doanh <span class="student-id">106424907</span></h3>
        <p><strong>Contributions:</strong> Designed and coded the jobs.html page.</p>
        <blockquote>
          <p class="quote" lang="la">Set yourself apart from the old condition. </p>
          <p class="quote-trans">— You are, after all, free spirits.</p>
        </blockquote>
      </article>

    </div>
  </section>

  <!-- 4. Mission + Vision  -->
  <section id="mission" aria-labelledby="mission-title">
    <h2 id="mission-title">Our mission and vision</h2>
    <p class="mv-intro">We aim for a better place where people can have access to education
      that fits their wallet. That's why we put money where our mouth is: at only large and private educational
      facilities. We hope that by providing our expertise to only the best and most privileged students, we will
      make the world better as a whole.</p>

    <div class="grid grid--2">

      <!-- Left: what we do today -->
      <article class="mv-card mv-card--mission">
        <h3>Mission</h3>
        <p>In practice: every release is tested with screen readers, keyboard-only navigation, and users
          with low vision before it ships.</p>

        <details class="mission-item" open>
          <summary>
            <h4>Access first</h4>
          </summary>
          <p>Every product ships meeting WCAG 2.2 AA, and we test with assistive technology before release.</p>
        </details>

        <details class="mission-item" open>
          <summary>
            <h4>Open by default</h4>
          </summary>
          <p>Our design system and accessibility checklists are published, so other small teams can reuse them.</p>
        </details>
      </article>

      <!-- Right: where we are heading -->
      <article class="mv-card mv-card--vision">
        <h3>Vision</h3>
        <p>Where we are heading: a platform that adapts to the learner rather than asking the learner to
          adapt to it.</p>

        <details class="mission-item" open>
          <summary>
            <h4>Low bandwidth</h4>
          </summary>
          <p>Pages are built to work on a 3G connection, because students are not always on campus wifi.</p>
        </details>

        <details class="mission-item" open>
          <summary>
            <h4>Local partnerships</h4>
          </summary>
          <p>We work with community education providers to keep course content affordable and relevant.</p>
        </details>
      </article>

    </div>
  </section>

  <!-- 5. The team -->
  <div class="grid grid--split">
    <section id="team" aria-labelledby="team-title">
      <h2 id="team-title">The team</h2>
      <dl class="facts">
        <div>
          <dt>Group name:</dt>
          <dd>Core Technology
            <ul>
              <li><strong>Class day:</strong> Saturday</li>
              <li><strong>Class time:</strong> 07:00 - 11:00</li>
            </ul>
          </dd>
        </div>
        <div>
          <dt>Course:</dt>
          <dd>COS10026 Web Technology</dd>
        </div>
        <div>
          <dt>Studio:</dt>
          <dd>G05 — Digital learning platforms</dd>
        </div>
      </dl>
    </section>

    <figure class="photo">
      <!-- Placeholder. -->
      <img src="images/group_photo.jpeg" alt="Group photo" width="800" height="600" />
      <figcaption>Figure 1. Group photo.</figcaption>
    </figure>
  </div>

  <!-- 6. Fun facts -->
  <section id="fun-facts" aria-labelledby="facts-title">
    <h2 id="facts-title">Fun facts</h2>
    <div class="table-wrap" role="region" aria-label="Fun facts table" tabindex="0">
      <table>
        <caption>Table 1. Fun facts about each member.</caption>
        <thead>
          <tr>
            <th scope="col">Member</th>
            <th scope="col">Dream job</th>
            <th scope="col">Hometown</th>
            <th scope="col">Hobbies</th>
          </tr>
        </thead>
        <tbody>
          <tr>
            <th scope="row"><a href="#member-1">Phan Cong Minh</a></th>
            <td>Software Engineer</td>
            <td>Ha Tinh</td>
            <td>Eat, sleep, drink</td>
          </tr>
          <tr>
            <th scope="row"><a href="#member-2">Nguyen Quang Dang</a></th>
            <td>Front-end architect</td>
            <td>Di An</td>
            <td>Play guitar and be sad</td>
          </tr>
          <tr>
            <th scope="row"><a href="#member-3">Pham Trong Quang</a></th>
            <td>IoT Engineering</td>
            <td>Nghe An</td>
            <td>Playing sports, travelling </td>
          </tr>
          <tr>
            <th scope="row"><a href="#member-4">Le Man Doanh</a></th>
            <td>Game developer</td>
            <td>Da Nang</td>
            <td>Play piano and be sad</td>
          </tr>
        </tbody>
      </table>
    </div>
  </section>

</main>

<?php include 'footer.inc'; ?>
