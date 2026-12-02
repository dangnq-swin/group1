<?php
require_once 'functions.inc';

const JOB_SEARCH_MAX = 100;

function job_search_form(string $query = ''): void
{ ?>
  <form class="job-search" action="search.php" method="get" role="search">
    <label for="job-search-q">Search jobs</label>
    <div class="job-search-row">
      <input type="search" id="job-search-q" name="q" value="<?= e($query) ?>"
        placeholder="e.g. Python, cloud, FED01" maxlength="<?= JOB_SEARCH_MAX ?>">
      <button type="submit">Search</button>
    </div>
  </form>
<?php }

function job_list(string $tag, string $items): void
{
    echo "<$tag>\n";
    foreach (explode("\n", $items) as $item) {
        echo '      <li>' . e($item) . "</li>\n";
    }
    echo "    </$tag>\n";
}

function job_card(array $job, bool $with_aside = false): void
{
    $id = 'job-' . strtolower($job['job_ref']); ?>
  <section class="job-card" id="<?= $id ?>" aria-labelledby="<?= $id ?>-title">
<?php if ($with_aside): ?>
    <aside class="aside-note" aria-labelledby="aside-title">
      <h2 id="aside-title">Good to know</h2>
      <p>
        Technology is constantly evolving, creating new opportunities for people to innovate, solve real-world
        problems, and shape the future. Whether you're an experienced professional or just starting your career, your
        next opportunity could be here.
      </p>
      <p>Ready to take the next step? Find out how to apply below.</p>
      <p><a href="apply.php">How to apply →</a></p>
    </aside>
<?php endif; ?>

    <div class="job-head">
      <h2 id="<?= $id ?>-title"><?= e($job['title']) ?></h2>
      <span class="job-ref">Ref: <?= e($job['job_ref']) ?></span>
    </div>

    <p class="job-meta">
      <strong>Salary:</strong> $<?= number_format($job['salary_min']) ?> – $<?= number_format($job['salary_max']) ?>
      AUD per annum ·
      <strong>Reports to:</strong> <?= e($job['reports_to']) ?>
    </p>

    <p><?= e($job['description']) ?></p>

    <h3>Key responsibilities</h3>
    <?php job_list('ol', $job['responsibilities']); ?>

    <h3>Essential requirements</h3>
    <?php job_list('ul', $job['essential_reqs']); ?>

    <h3>Preferable requirements</h3>
    <?php job_list('ul', $job['preferable_reqs']); ?>

    <div class="btn-row" style="margin-top: 1.25rem;">
      <a class="btn" href="apply.php?job_ref=<?= e($job['job_ref']) ?>">Apply for this role</a>
    </div>
  </section>
<?php }
