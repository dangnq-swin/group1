<?php
require_once 'settings.php';

function db_connect(): mysqli
{
    global $host, $user, $pwd, $sql_db;
    $conn = mysqli_connect($host, $user, $pwd, $sql_db);
    mysqli_set_charset($conn, 'utf8mb4');
    return $conn;
}

function e(?string $value): string
{
    return htmlspecialchars($value ?? '', ENT_QUOTES);
}
