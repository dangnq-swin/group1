<?php
/*
 * Shared <head> and site header.
 * Set these before including:
 *   $page_title  - text after "Core Technology: " in the <title>
 *   $page_styles - extra stylesheets in styles/, e.g. ['index.css']
 *   $page_head   - optional extra markup for <head> (e.g. an embedded <style>)
 */
$page_title  = $page_title  ?? '';
$page_styles = $page_styles ?? [];
$page_head   = $page_head   ?? '';
?>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Core Technology<?= $page_title !== '' ? ': ' . htmlspecialchars($page_title) : '' ?></title>

    <link rel="stylesheet" href="styles/fonts.css">
    <link rel="stylesheet" href="styles/styles.css">
<?php foreach ($page_styles as $sheet): ?>
    <link rel="stylesheet" href="styles/<?= htmlspecialchars($sheet) ?>">
<?php endforeach; ?>
<?= $page_head ?>
</head>

<body>

<header>
    <a class="brand" href="index.php">
        <span class="brand-mark" aria-hidden="true">
            <img src="images/brandmark.svg" alt="" width="32" height="32">
        </span>
        <span>
            <span class="brand-name">Core Technology</span>
            <span class="brand-slogan">You have the core. We build the rest</span>
        </span>
    </a>
