<?php
$page_title   = 'Job search';
$page_styles  = ['job.css'];
$current_page = 'jobs.php';

require_once 'jobs.inc';

$raw = $_GET['q'] ?? '';
$valid = is_string($raw) && mb_check_encoding($raw, 'UTF-8');
$query = $valid ? trim(preg_replace('/\s+/u', ' ', $raw)) : '';
$jobs = [];
$error = null;

if (!$valid) {
    $error = 'That search could not be read. Please try different words.';
} elseif (mb_strlen($query) > JOB_SEARCH_MAX) {
    $error = 'Searches can be at most ' . JOB_SEARCH_MAX . ' characters.';
}

if ($error === null && $query !== '') {
    try {
        $conn = db_connect();
        $stmt = mysqli_prepare($conn,
            'SELECT * FROM jobs
             WHERE job_ref LIKE ? OR title LIKE ? OR reports_to LIKE ? OR description LIKE ?
                OR responsibilities LIKE ? OR essential_reqs LIKE ? OR preferable_reqs LIKE ?
             ORDER BY RIGHT(job_ref, 2)');
        // Escape LIKE wildcards so "%" and "_" in the search are matched literally.
        $pattern = '%' . addcslashes($query, '%_\\') . '%';
        mysqli_stmt_bind_param($stmt, 'sssssss',
            $pattern, $pattern, $pattern, $pattern, $pattern, $pattern, $pattern);
        mysqli_stmt_execute($stmt);
        $jobs = mysqli_fetch_all(mysqli_stmt_get_result($stmt), MYSQLI_ASSOC);
        mysqli_stmt_close($stmt);
        mysqli_close($conn);
    } catch (mysqli_sql_exception $e) {
        $db_error = true;
    }
}
?>
<?php include 'header.inc'; ?>
<?php include 'nav.inc'; ?>

<main id="main" class="stack">

  <section class="page-intro" aria-labelledby="search-title">
    <p class="eyebrow">Careers</p>
    <h1 id="search-title">Search results</h1>
<?php if ($error !== null): ?>
    <p class="lede" role="alert"><?= e($error) ?></p>
<?php elseif ($query === ''): ?>
    <p class="lede">Enter a keyword, skill, or job reference to search our open positions.</p>
<?php elseif (!empty($db_error)): ?>
    <p class="lede">Search is unavailable right now. Please try again later.</p>
<?php else: ?>
    <p class="lede" role="status">
      <?= count($jobs) ?> <?= count($jobs) === 1 ? 'position matches' : 'positions match' ?>
      “<?= e($query) ?>”.
    </p>
<?php endif; ?>
<?php job_search_form($error === null ? $query : ''); ?>
    <p><a href="jobs.php">← View all positions</a></p>
  </section>

<?php foreach ($jobs as $job): ?>
<?php job_card($job); ?>

<?php endforeach; ?>
</main>

<?php include 'footer.inc'; ?>
