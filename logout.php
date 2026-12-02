<?php
require_once 'auth.inc';

// Logout is POST-only so other sites can't log the manager out with a link.
if ($_SERVER['REQUEST_METHOD'] !== 'POST' || !csrf_valid()) {
    header('Location: manage.php');
    exit;
}

$_SESSION = [];
$params = session_get_cookie_params();
setcookie(session_name(), '', time() - 3600, $params['path'], $params['domain'], $params['secure'], $params['httponly']);
session_destroy();

header('Location: login.php');
exit;
