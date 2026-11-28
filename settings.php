<?php
$host = "localhost";
$user = "root";
$pwd = "";
$sql_db = "core_technology";

// DDEV container shim
if (getenv('IS_DDEV_PROJECT') === 'true') {
    $host = "db";
    $pwd = "root";
}
