<?php
require_once 'auth.inc';

if (current_user() !== null) {
    header('Location: manage.php');
    exit;
}

$error = '';
$username = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $username = is_string($_POST['username'] ?? null) ? trim($_POST['username']) : '';
    $password = is_string($_POST['password'] ?? null) ? $_POST['password'] : '';

    if (!csrf_valid()) {
        $error = 'Your session expired. Please try again.';
    } elseif ($username === '' || $password === '') {
        $error = 'Enter both a username and a password.';
    } else {
        try {
            $conn = db_connect();
            $stmt = mysqli_prepare($conn, 'SELECT password_hash FROM user WHERE username = ?');
            mysqli_stmt_bind_param($stmt, 's', $username);
            mysqli_stmt_execute($stmt);
            $row = mysqli_fetch_assoc(mysqli_stmt_get_result($stmt));
            mysqli_stmt_close($stmt);
            mysqli_close($conn);

            if ($row && password_verify($password, $row['password_hash'])) {
                // New session id on login prevents session fixation.
                session_regenerate_id(true);
                $_SESSION['username'] = $username;
                unset($_SESSION['csrf_token']);
                header('Location: manage.php');
                exit;
            }
            $error = 'Incorrect username or password.';
        } catch (mysqli_sql_exception $e) {
            $error = 'We could not check your login right now. Please try again later.';
        }
    }
}

$page_title  = 'Manager login';
$page_styles = ['apply.css'];
?>
<?php include 'header.inc'; ?>
<?php include 'nav.inc'; ?>

<main id="main" class="stack">
  <section class="hero-copy">
    <h1>Manager login</h1>
    <p>Sign in to review and manage applications.</p>
  </section>

<?php if ($error !== ''): ?>
  <p class="form-errors" role="alert"><?= e($error) ?></p>
<?php endif; ?>

  <form action="login.php" method="post" novalidate>
    <?= csrf_field() ?>
    <div class="form-grid">
      <div class="field">
        <label for="username">Username</label>
        <input type="text" id="username" name="username" value="<?= e($username) ?>" autocomplete="username"
          required>
      </div>
      <div class="field">
        <label for="password">Password</label>
        <input type="password" id="password" name="password" autocomplete="current-password" required>
      </div>
    </div>
    <div class="btn-row">
      <button type="submit">Log in</button>
    </div>
  </form>
</main>

<?php include 'footer.inc'; ?>
