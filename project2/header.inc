<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Core Technology</title>

    <link rel="stylesheet" href="styles/fonts.css">
    <link rel="stylesheet" href="styles/styles.css">
    <link rel="stylesheet" href="styles/index.css">
    <link rel="stylesheet" href="styles/animation.css">

    <style>
        h2 strong {
            display: inline-block;
            background-color: var(--coral);
            color: var(--bg);
            padding: 0 0.2em 0.05em;
        }

        del {
            text-decoration: none;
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
</header>
