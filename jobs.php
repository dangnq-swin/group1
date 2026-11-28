<?php
$page_title   = 'Jobs';
$page_styles  = ['job.css'];
$current_page = 'jobs.php';

require_once 'jobs.inc';

$jobs = [];
try {
    $conn = db_connect();
    $result = mysqli_query($conn, 'SELECT * FROM jobs ORDER BY RIGHT(job_ref, 2)');
    $jobs = mysqli_fetch_all($result, MYSQLI_ASSOC);
    mysqli_close($conn);
} catch (mysqli_sql_exception $e) {
    $db_error = true;
}
?>
<?php include 'header.inc'; ?>
<?php include 'nav.inc'; ?>

<main id="main" class="stack">

  <!-- ============ PAGE INTRO ============ -->
  <section class="page-intro" aria-labelledby="jobs-title">
    <p class="eyebrow">Careers</p>
    <h1 id="jobs-title">Open positions</h1>
    <p class="lede">
      Explore exciting career opportunities in technology. Join our team of passionate professionals, work on
      innovative projects, and grow your skills in a collaborative environment.
    </p>
<?php job_search_form(); ?>
  </section>

<?php if (!empty($db_error)): ?>
  <p class="note">Job listings are unavailable right now. Please try again later.</p>
<?php endif; ?>
<?php foreach ($jobs as $i => $job): ?>
<?php job_card($job, $i === 0); ?>

<?php endforeach; ?>
  <!-- ============ CLOSING NOTE ============ -->
  <section class="note-section" aria-labelledby="jobs-note-title">
    <h2 id="jobs-note-title">Applications from all backgrounds welcome</h2>
    <p>
      At Core Technology, we believe great ideas come from diverse perspectives. We welcome applicants of all
      backgrounds, experiences, and skill levels. What matters most is your passion for technology, willingness to
      learn, and desire to make a difference.
    </p>
  </section>
</main>

<?php include 'footer.inc'; ?>
