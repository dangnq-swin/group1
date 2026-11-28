<?php
/* Main navigation. Set $current_page (e.g. 'jobs.php') to mark the active link. */
$current_page = $current_page ?? '';
$nav_links = [
    'index.php' => 'Home',
    'jobs.php'  => 'Jobs',
    'apply.php' => 'Apply',
    'about.php' => 'About',
];
?>
<nav class="nav" aria-label="Main navigation">
<?php foreach ($nav_links as $href => $label): ?>
    <a href="<?= $href ?>"<?= $href === $current_page ? ' aria-current="page"' : '' ?>><?= $label ?></a>
<?php endforeach; ?>
</nav>
</header>
