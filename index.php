<?php
$page_title   = 'Home';
$page_styles  = ['index.css', 'animation.css'];
$current_page = 'index.php';
ob_start(); ?>
    <style>
        /* Required embedded */
        h2 strong {
            display: inline-block;
            background-color: var(--coral);
            color: var(--bg);
            padding: 0 0.2em 0.05em;
        }

        del {
            text-decoration: none;
            /* remove default horizontal line */
            position: relative;
            display: inline-block;
        }

        del::after {
            content: "";
            position: absolute;
            top: 50%;
            left: -10%;
            width: 120%;
            height: 2px;
            background-color: currentColor;
            transform: translateY(-50%) rotate(-15deg);
        }
    </style>
<?php $page_head = ob_get_clean(); ?>
<?php include 'header.inc'; ?>
<?php include 'nav.inc'; ?>

<main id="main">
    <!--pitch hook -->
    <section class="panel pitch-hero" aria-labelledby="pitch-title" id="pitch">
        <div class="play-screen">
            <div class="player">
                <div class="player__titlebar" aria-hidden="true">
                    <span class="player__title">Press play for pitch</span>
                    <span class="player__winbtns">
                        <span><svg viewBox="0 0 16 16" focusable="false">
                                <path d="M3 12h10" />
                            </svg></span>
                        <span><svg viewBox="0 0 16 16" focusable="false">
                                <rect x="3" y="3" width="10" height="10" />
                            </svg></span>
                        <span><svg viewBox="0 0 16 16" focusable="false">
                                <path d="M3.5 3.5l9 9m0-9-9 9" />
                            </svg></span>
                    </span>
                </div>
                <div class="player__body">
                    <div class="transport">
                        <!-- dummy keys: decoration only -->
                        <span class="transport__skip" aria-hidden="true"><svg viewBox="0 0 48 56" focusable="false">
                                <path d="M21 8 3 28l18 20Z" />
                                <path d="M38 8 20 28l18 20Z" />
                            </svg></span>
                        <input type="checkbox" id="play" name="play" class="transport__play" autocomplete="on"
                            aria-label="Press play to start the pitch">
                        <span class="transport__skip" aria-hidden="true"><svg viewBox="0 0 48 56" focusable="false">
                                <path d="M10 8l18 20L10 48Z" />
                                <path d="M27 8l18 20L27 48Z" />
                            </svg></span>
                    </div>
                </div>
            </div>
        </div>
        <!-- Marquee, -50% loop so two identical loops so that it can be seamless,
             avoid blank conveyor -->
        <div class="marquee">
            <div class="marquee__track">
                <div class="marquee__group">
                    <span class="marquee__item">More money!</span>
                    <span class="marquee__item">Less work!</span>
                    <span class="marquee__item">It&apos;s basically free if you don't think too hard about
                        it!</span>
                    <span class="marquee__item">Hire us now!</span>
                    <span class="marquee__item">Terms and conditions may apply.</span>
                </div>
                <div class="marquee__group" aria-hidden="true">
                    <span class="marquee__item">More money!</span>
                    <span class="marquee__item">Less work!</span>
                    <span class="marquee__item">It&apos;s basically free if you don't think too hard about
                        it!</span>
                    <span class="marquee__item">Hire us now!</span>
                    <span class="marquee__item">Terms and conditions may apply.</span>
                </div>
            </div>
        </div>
        <div class="pitch-hero__type">
            <h1 id="pitch-title" class="pitch-title">
                We help your educational institution make <span class="money">money</span>.
            </h1>
            <h2 class="pitch-subtitle">
                Our promise:
                <strong>more</strong> money for <strong>less</strong> work.
                That&apos;s it.
                Free money. Win-win.
            </h2>
            <p class="panel-hint panel-hint--hero" aria-hidden="true">
                <a href="#pitch-more">
                    <span>&iquest;it sounds too good to be true?</span>
                    <span class="hint-arrows">
                        <span class="hint-arrow"></span>
                        <span class="hint-arrow"></span>
                        <span class="hint-arrow"></span>
                    </span>
                </a>
            </p>
        </div>
    </section>

    <!-- Pitch copy 1st -->
    <section class="panel" id="pitch-more" aria-label="Our pitch, part one">
        <div class="grid grid--split">
            <div data-mobile-pane>
                <div class="pitch-copy">
                    <div class="anim--wipe">
                        <p class="pitch-standfirst">You, or your institution, might ask rhetorically:</p>
                        <p class="pitch-quote">
                            How do we make <span class="money">more money</span> while being more
                            <del>woke</del> accessible?
                        </p>
                    </div>
                    <div class="deck-compare">
                        <div class="deck-compare__card anim--float">
                            <h3 class="deck-compare__title">Their Problems</h3>
                            <p class="deck-compare__desc">
                                LMS portal straight out of the 90s, triple-digit-columns spreadsheets,
                                customer support with posh accents, and sclerotically beige suits
                                that would rather play it safe.
                            </p>
                        </div>
                        <div class="deck-compare__card deck-compare__card--synergy anim--float">
                            <h3 class="deck-compare__title">Our Solutions</h3>
                            <p class="deck-compare__desc">
                                Bespoke WCAG-compliant learning platforms, expertly crafted by
                                our generational software artisans,
                                and workflows made for students that will uncannily
                                integrate with zero friction.
                            </p>
                        </div>
                    </div>
                </div>
            </div>
            <div data-mobile-pane>
                <figure class="photo anim--zoom">
                    <object data="images/company-illustration.svg" type="image/svg+xml"
                        aria-label="Abstract wireframe illustration of Core Technology LMS interface">
                        <img src="images/company-illustration.svg"
                            alt="Abstract wireframe illustration of Core Technology LMS interface">
                    </object>
                    <figcaption>Core Technology LMS: unified digital learning and accessibility suite</figcaption>
                </figure>
            </div>
        </div>
        <p class="panel-hint" aria-hidden="true"><a href="#pitch-profit">Read on</a></p>
    </section>

    <!-- Pitch copy 2nd -->
    <section class="panel" id="pitch-profit" aria-label="Our pitch, part two">
        <div class="pitch-copy">
            <p class="pitch-standfirst">Nowadays, education is all</p>
            <p class="pitch-quote pitch-quote--stack anim--place">
                <span>profit-first,</span>
                <span>quality-later.</span>
            </p>
            <p class="pitch-lead">
                We constructed our tools to<span class="money" style="box-shadow: none;">maximize shareholder
                    value</span> and to help the little guys &mdash; you and I &mdash;
                enjoy our work less:
            </p>
            <div class="deck-stats">
                <div class="deck-stat">
                    <span class="deck-stat__num">+67%</span>
                    <span class="deck-stat__label">Shareholder Satisfaction</span>
                    <p class="deck-stat__desc">
                        Flashy UIs that would look great as B-roll footage for promotional videos,
                        demo days, and in case investors or C-suites try to disguise as new employees.
                    </p>
                </div>
                <div class="deck-stat">
                    <span class="deck-stat__num">&ge; 4.5:1</span>
                    <span class="deck-stat__label">WCAG Contrast</span>
                    <p class="deck-stat__desc">
                        Obsessively dialed <span class="pitch-ratio">foreground-to-background</span> and other such
                        ratios.
                        We'll even give you a badge via request.
                    </p>
                </div>
                <div class="deck-stat">
                    <span class="deck-stat__num">&infin;</span>
                    <span class="deck-stat__label">Synergy Multiplier</span>
                    <p class="deck-stat__desc">
                        Vague-sounding tools&trade; replacing your legacy tooling with future-legacy tooling.
                    </p>
                </div>
            </div>
        </div>
        <p class="panel-hint" aria-hidden="true"><a href="#products">Our tools below</a></p>
    </section>

    <!-- List our products -->
    <section class="panel" aria-labelledby="products-title" id="products">
        <div class="grid grid--split">
            <div data-mobile-pane>
                <div class="product-search" role="search" aria-label="Search our products">
                    <label for="product-search-input">Look up your perfect tool</label>
                    <div class="product-search__row">
                        <input class="product-search__input" id="product-search-input" type="search"
                            placeholder="e.g. accessibility audit, LMS integration, student analytics"
                            autocomplete="off">
                        <button class="product-search__button" type="button">Search</button>
                    </div>
                </div>
                <p class="panel-hint table-hint">Scroll the table</p>
                <!-- Scroll box keeps the table from clipping the page on narrow screens. -->
                <div class="table-wrap anim--slide" role="region" aria-label="Product suites table" tabindex="0">
                    <table>
                        <thead>
                            <tr>
                                <th scope="col" rowspan="2">Suite</th>
                                <th scope="col" colspan="2">Tooling</th>
                                <th scope="col" rowspan="2">Deployment</th>
                            </tr>
                            <tr>
                                <th scope="col">Module</th>
                                <th scope="col">Replaces</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <th scope="row" rowspan="3">Overhauling Suite</th>
                                <td>Virtual Cockpit&trade;</td>
                                <td>Every spreadsheet you own</td>
                                <td rowspan="3">Web, on-premise, Android Auto (beta)</td>
                            </tr>
                            <tr>
                                <td>LLM Analytics&trade;</td>
                                <td>Overworked data scientist(s)</td>
                            </tr>
                            <tr>
                                <td>4.5:1 Badge</td>
                                <td>Accessibility audits</td>
                            </tr>
                            <tr>
                                <th scope="row" rowspan="2">Profitmaxxing Suite</th>
                                <td>Donor-Likelihood Index&trade;</td>
                                <td>Admissions officer(s)</td>
                                <td rowspan="2">Web only</td>
                            </tr>
                            <tr>
                                <td>In-Shareholders-Boots Putter&trade;</td>
                                <td>Your conscience</td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </div>
            <!-- Heading + stock photo occupy the right column -->
            <div data-mobile-pane>
                <h2 id="products-title" class="products-heading">Here's what's in the Arsenal: we don't come
                    second.</h2>
                <figure class="photo anim--zoom">
                    <img src="images/pexels-photo-5717719.jpeg" alt="Person working with a laptop" />
                    <figcaption>Working with our tools is extremely simple. Just look at this stock photo!
                    </figcaption>
                </figure>
            </div>
        </div>
        <p class="panel-hint products-hint" aria-hidden="true"><a href="#testimonials">Our
                testimonials below</a></p>
    </section>

    <!-- Testimonials -->
    <section class="panel" aria-labelledby="testimonials-title" id="testimonials">
        <h2 id="testimonials-title">Don't take our word for it. Read some raving reviews that we cherry
            picked:
        </h2>
        <blockquote>
            <p> Before I tried the Core Technology's In-Shareholders-Boots Putter&trade;.
                I had the impression that investors were only there to leech off our profits and to
                push us to further commercialize our operations, but afterward I now understand that they're
                too are
                human,
                they need to feed their family and pay for their yachts' fuel too. I am now a more empathetic
                person.
            </p>
            <footer>&mdash;Professor A (he/him), <cite>After trying our product</cite></footer>
        </blockquote>
        <blockquote>
            <p> I am quite fond of the new web page redesigns, which had
                an increased contrast and the color palette was red-green
                colorblind friendly too. And they also let me choose my pronouns,
                which I suppose is a really nice gesture. I genuinely don't have
                anything sarcastic to say about this.
            </p>
            <footer>&mdash;Lilith (she/they), <cite>In an anonymous feedback</cite></footer>
        </blockquote>
        <blockquote>
            <p> I feel like the trend of educational companies focusing on accessibility and
                equity for increasingly-diverse students is an objectively good thing, however
                I doubt that this skyrocketing effect will continue to last. A primary concern
                is that our company will need to face a market that will soon be saturated.
                But I'm still confident in our products.
            </p>
            <footer>&mdash;Dayvon Daquan Bennett, CEO<sub>-block</sub> (rest/in/power)</footer>
        </blockquote>
        <p class="panel-hint" aria-hidden="true"><a href="#offers">Our
                offers below</a></p>
    </section>

    <section class="panel" aria-labelledby="offers-title" id="offers">
        <h2 id="offers-title">Wanna work with us? Actually, we're not looking for any further clients,
            sorry about that. However, wanna work for us? We're hiring!
        </h2>
        <p>Please check the jobs section of this web page for further details:</p>
        <div class="offers-cta">
            <p class="panel-hint" aria-hidden="true" style="padding-bottom: 5rem;">Click me &darr;</p>
            <a class="button offers-cta__btn" href="./jobs.php">Let's get
                employed</a>
            <p class="panel-hint" aria-hidden="true" style="padding-top: 6rem;">Click me &uarr;</p>

            <span class="offers-cta__arrows" aria-hidden="true">
                <span class="offers-cta__arrow"></span>
                <span class="offers-cta__arrow"></span>
                <span class="offers-cta__arrow"></span>
                <span class="offers-cta__arrow"></span>
                <span class="offers-cta__arrow"></span>
                <span class="offers-cta__arrow"></span>
                <span class="offers-cta__arrow"></span>
                <span class="offers-cta__arrow"></span>
            </span>
        </div>
        <p class="panel-hint" aria-hidden="true"><a href="#pitch">Read
                our pitch again</a></p>
    </section>
</main>

<?php include 'footer.inc'; ?>
