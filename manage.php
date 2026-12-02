<?php
require_once 'auth.inc';
require_once 'eoi.inc';

require_login();

const SORT_OPTIONS = [
    'eoi'        => ['EOI number', 'EOInumber'],
    'job_ref'    => ['Job reference', 'job_ref, EOInumber'],
    'first_name' => ['First name', 'first_name, last_name'],
    'last_name'  => ['Last name', 'last_name, first_name'],
    'status'     => ['Status', 'status, EOInumber'],
    'newest'     => ['Newest first', 'submitted_at DESC, EOInumber DESC'],
];

function query_param(string $name): string
{
    $value = $_GET[$name] ?? '';
    return is_string($value) ? trim($value) : '';
}

$filters = [
    'job_ref'    => strtoupper(query_param('job_ref')),
    'first_name' => query_param('first_name'),
    'last_name'  => query_param('last_name'),
    'sort'       => query_param('sort'),
];
if (!isset(SORT_OPTIONS[$filters['sort']])) {
    $filters['sort'] = 'eoi';
}
$self = 'manage.php?' . http_build_query(array_filter($filters, fn ($v) => $v !== ''));

$errors = [];
$message = $_SESSION['flash'] ?? '';
unset($_SESSION['flash']);
$confirm_delete = null;

try {
    $conn = db_connect();
    ensure_eoi_table($conn);

    if ($_SERVER['REQUEST_METHOD'] === 'POST') {
        $action = $_POST['action'] ?? '';

        if (!csrf_valid()) {
            $errors[] = 'Your session expired. Please try again.';
        } elseif ($action === 'status') {
            $eoi = filter_var($_POST['eoi'] ?? '', FILTER_VALIDATE_INT, ['options' => ['min_range' => 1]]);
            $status = $_POST['status'] ?? '';
            if ($eoi === false || !in_array($status, EOI_STATUSES, true)) {
                $errors[] = 'Invalid status update.';
            } else {
                $stmt = mysqli_prepare($conn, 'UPDATE eoi SET status = ? WHERE EOInumber = ?');
                mysqli_stmt_bind_param($stmt, 'si', $status, $eoi);
                mysqli_stmt_execute($stmt);
                mysqli_stmt_close($stmt);
                $_SESSION['flash'] = "EOI $eoi is now $status.";
                header("Location: $self");
                exit;
            }
        } elseif ($action === 'delete') {
            $job_ref = is_string($_POST['job_ref'] ?? null) ? strtoupper(trim($_POST['job_ref'])) : '';
            if (!preg_match('/^[A-Z]{3}\d{2}$/', $job_ref)) {
                $errors[] = 'Choose a valid job reference to delete.';
            } elseif (($_POST['confirm'] ?? '') === 'yes') {
                $stmt = mysqli_prepare($conn, 'DELETE FROM eoi WHERE job_ref = ?');
                mysqli_stmt_bind_param($stmt, 's', $job_ref);
                mysqli_stmt_execute($stmt);
                $deleted = mysqli_stmt_affected_rows($stmt);
                mysqli_stmt_close($stmt);
                $_SESSION['flash'] = "Deleted $deleted EOI(s) for $job_ref.";
                header("Location: $self");
                exit;
            } else {
                $stmt = mysqli_prepare($conn, 'SELECT COUNT(*) FROM eoi WHERE job_ref = ?');
                mysqli_stmt_bind_param($stmt, 's', $job_ref);
                mysqli_stmt_execute($stmt);
                $count = (int) mysqli_fetch_row(mysqli_stmt_get_result($stmt))[0];
                mysqli_stmt_close($stmt);
                $confirm_delete = ['job_ref' => $job_ref, 'count' => $count];
            }
        } else {
            $errors[] = 'Unknown action.';
        }
    }

    if ($filters['job_ref'] !== '' && !preg_match('/^[A-Z]{3}\d{2}$/', $filters['job_ref'])) {
        $errors[] = 'Job reference filter must be 3 letters followed by 2 digits, e.g. FED01.';
        $filters['job_ref'] = '';
    }

    $where = [];
    $types = '';
    $params = [];
    foreach (['job_ref', 'first_name', 'last_name'] as $column) {
        if ($filters[$column] !== '') {
            $where[] = "$column = ?";
            $types .= 's';
            $params[] = $filters[$column];
        }
    }
    $sql = 'SELECT * FROM eoi'
        . ($where ? ' WHERE ' . implode(' AND ', $where) : '')
        . ' ORDER BY ' . SORT_OPTIONS[$filters['sort']][1];

    $stmt = mysqli_prepare($conn, $sql);
    if ($params) {
        mysqli_stmt_bind_param($stmt, $types, ...$params);
    }
    mysqli_stmt_execute($stmt);
    $eois = mysqli_fetch_all(mysqli_stmt_get_result($stmt), MYSQLI_ASSOC);
    mysqli_stmt_close($stmt);

    $job_refs = array_column(
        mysqli_fetch_all(mysqli_query($conn, 'SELECT DISTINCT job_ref FROM eoi ORDER BY job_ref')),
        0
    );

    mysqli_close($conn);
} catch (mysqli_sql_exception $e) {
    $errors[] = 'The database is unavailable right now. Please try again later.';
    $eois = [];
    $job_refs = [];
}

$skill_labels = array_flip(EOI_SKILLS);

$page_title  = 'Manage applications';
$page_styles = ['apply.css', 'manage.css'];
?>
<?php include 'header.inc'; ?>
<?php include 'nav.inc'; ?>

<main id="main" class="stack">
  <section class="hero-copy manage-head">
    <div>
      <h1>Manage applications</h1>
      <p>Signed in as <strong><?= e(current_user()) ?></strong>.</p>
    </div>
    <form action="logout.php" method="post">
      <?= csrf_field() ?>
      <button type="submit">Log out</button>
    </form>
  </section>

<?php if ($message !== ''): ?>
  <p class="form-success" role="status"><?= e($message) ?></p>
<?php endif; ?>
<?php if ($errors): ?>
  <ul class="form-errors" role="alert">
<?php foreach ($errors as $error): ?>
    <li><?= e($error) ?></li>
<?php endforeach; ?>
  </ul>
<?php endif; ?>

<?php if ($confirm_delete): ?>
  <section class="confirm-box" aria-labelledby="confirm-heading">
    <h2 id="confirm-heading">Delete applications for <?= e($confirm_delete['job_ref']) ?>?</h2>
<?php if ($confirm_delete['count'] === 0): ?>
    <p>There are no EOIs for this job reference.</p>
    <p><a href="<?= e($self) ?>">Back</a></p>
<?php else: ?>
    <p>This permanently deletes <strong><?= $confirm_delete['count'] ?></strong> EOI(s). It cannot be undone.</p>
    <form action="<?= e($self) ?>" method="post" class="btn-row">
      <?= csrf_field() ?>
      <input type="hidden" name="action" value="delete">
      <input type="hidden" name="job_ref" value="<?= e($confirm_delete['job_ref']) ?>">
      <input type="hidden" name="confirm" value="yes">
      <button type="submit" class="button--danger">Yes, delete them</button>
      <a class="button" href="<?= e($self) ?>">Cancel</a>
    </form>
<?php endif; ?>
  </section>
<?php endif; ?>

  <form action="manage.php" method="get" novalidate>
    <h2>Find applications</h2>
    <div class="form-grid">
      <div class="field">
        <label for="filter-job">Job reference</label>
        <input type="text" id="filter-job" name="job_ref" value="<?= e($filters['job_ref']) ?>" placeholder="FED01">
      </div>
      <div class="field">
        <label for="filter-sort">Sort by</label>
        <select id="filter-sort" name="sort">
<?php foreach (SORT_OPTIONS as $key => [$label]): ?>
          <option value="<?= $key ?>"<?= $key === $filters['sort'] ? ' selected' : '' ?>><?= $label ?></option>
<?php endforeach; ?>
        </select>
      </div>
      <div class="field">
        <label for="filter-first">First name</label>
        <input type="text" id="filter-first" name="first_name" value="<?= e($filters['first_name']) ?>">
      </div>
      <div class="field">
        <label for="filter-last">Last name</label>
        <input type="text" id="filter-last" name="last_name" value="<?= e($filters['last_name']) ?>">
      </div>
    </div>
    <div class="btn-row">
      <button type="submit">Search</button>
      <a class="button" href="manage.php">Show all</a>
    </div>
  </form>

  <section aria-labelledby="results-heading">
    <h2 id="results-heading"><?= count($eois) ?> application<?= count($eois) === 1 ? '' : 's' ?></h2>
<?php if ($eois): ?>
    <div class="table-wrap">
      <table>
        <thead>
          <tr>
            <th scope="col">EOI</th>
            <th scope="col">Job</th>
            <th scope="col">Applicant</th>
            <th scope="col">Address</th>
            <th scope="col">Skills</th>
            <th scope="col">Submitted</th>
            <th scope="col">Status</th>
          </tr>
        </thead>
        <tbody>
<?php foreach ($eois as $row): ?>
          <tr>
            <th scope="row"><?= (int) $row['EOInumber'] ?></th>
            <td><?= e($row['job_ref']) ?></td>
            <td>
              <?= e($row['first_name'] . ' ' . $row['last_name']) ?><br>
              <small>
                Born <?= e(date('d/m/Y', strtotime($row['dob']))) ?> · <?= e(EOI_GENDERS[$row['gender']] ?? $row['gender']) ?><br>
                <a href="mailto:<?= e($row['email']) ?>"><?= e($row['email']) ?></a><br>
                <?= e($row['phone']) ?>
              </small>
            </td>
            <td><?= e($row['street']) ?><br><?= e($row['suburb'] . ' ' . $row['state'] . ' ' . $row['postcode']) ?></td>
            <td>
              <?= e(implode(', ', array_map(fn ($col) => $skill_labels[$col], array_keys(array_filter(
                  array_intersect_key($row, $skill_labels)
              ))))) ?>
<?php if ($row['other_skills'] !== null): ?>
              <br><small><?= nl2br(e($row['other_skills'])) ?></small>
<?php endif; ?>
            </td>
            <td><?= e(date('d/m/Y H:i', strtotime($row['submitted_at']))) ?></td>
            <td>
              <form action="<?= e($self) ?>" method="post" class="status-form">
                <?= csrf_field() ?>
                <input type="hidden" name="action" value="status">
                <input type="hidden" name="eoi" value="<?= (int) $row['EOInumber'] ?>">
                <label class="visually-hidden" for="status-<?= (int) $row['EOInumber'] ?>">Status for EOI <?= (int) $row['EOInumber'] ?></label>
                <select id="status-<?= (int) $row['EOInumber'] ?>" name="status">
<?php foreach (EOI_STATUSES as $status): ?>
                  <option<?= $status === $row['status'] ? ' selected' : '' ?>><?= $status ?></option>
<?php endforeach; ?>
                </select>
                <button type="submit">Save</button>
              </form>
            </td>
          </tr>
<?php endforeach; ?>
        </tbody>
      </table>
    </div>
<?php else: ?>
    <p>No applications match these filters.</p>
<?php endif; ?>
  </section>

<?php if ($job_refs): ?>
  <form action="<?= e($self) ?>" method="post">
    <h2>Delete applications for a job</h2>
    <?= csrf_field() ?>
    <input type="hidden" name="action" value="delete">
    <div class="form-grid">
      <div class="field">
        <label for="delete-job">Job reference</label>
        <select id="delete-job" name="job_ref">
<?php foreach ($job_refs as $ref): ?>
          <option><?= e($ref) ?></option>
<?php endforeach; ?>
        </select>
      </div>
    </div>
    <div class="btn-row">
      <button type="submit" class="button--danger">Delete all EOIs for this job…</button>
    </div>
  </form>
<?php endif; ?>
</main>

<?php include 'footer.inc'; ?>
