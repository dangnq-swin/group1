<?php
require_once 'eoi.inc';

start_session();

if ($_SERVER['REQUEST_METHOD'] !== 'POST' || empty($_POST)) {
    header('Location: apply.php');
    exit;
}

function clean(string $name): string
{
    $value = $_POST[$name] ?? '';
    if (!is_string($value) || !mb_check_encoding($value, 'UTF-8')) {
        return '';
    }
    return stripslashes(trim($value));
}

$job_ref    = strtoupper(clean('job_ref'));
$first_name = clean('first_name');
$last_name  = clean('last_name');
$dob_input  = clean('dob');
$gender     = clean('gender');
$street     = clean('street');
$suburb     = clean('suburb');
$state      = clean('state');
$postcode   = clean('postcode');
$email      = clean('email');
$phone      = clean('phone');
$other      = clean('other_skills');
$skills     = is_array($_POST['skills'] ?? null) ? $_POST['skills'] : [];

$errors = [];

if ($job_ref === '') {
    $errors[] = 'Job reference number is required.';
} elseif (!preg_match('/^[A-Z]{3}\d{2}$/', $job_ref)) {
    $errors[] = 'Job reference number must be 3 letters followed by 2 digits, e.g. FED01.';
}

foreach (['First name' => $first_name, 'Last name' => $last_name] as $label => $name) {
    if ($name === '') {
        $errors[] = "$label is required.";
    } elseif (mb_strlen($name) > 20) {
        $errors[] = "$label must be at most 20 characters.";
    } elseif (!preg_match("/^\p{L}+(?:[ '’-]\p{L}+)*$/u", $name)) {
        // Single spaces, hyphens and apostrophes between letters, e.g. O'Brien, Mary-Jane, Van Der Berg.
        $errors[] = "$label may only contain letters, with single spaces, hyphens or apostrophes between them.";
    }
}

$dob = null;
if ($dob_input === '') {
    $errors[] = 'Date of birth is required.';
} elseif (!preg_match('#^(\d{2})/(\d{2})/(\d{4})$#', $dob_input, $m) || !checkdate((int) $m[2], (int) $m[1], (int) $m[3])) {
    $errors[] = 'Date of birth must be a real date in dd/mm/yyyy format.';
} else {
    $dob = new DateTimeImmutable("$m[3]-$m[2]-$m[1]");
    $age = $dob->diff(new DateTimeImmutable('today'))->y;
    if ($dob > new DateTimeImmutable('today') || $age < 15 || $age > 80) {
        $errors[] = 'Applicants must be between 15 and 80 years old.';
    }
}

if (!array_key_exists($gender, EOI_GENDERS)) {
    $errors[] = 'Please select a gender option.';
}

foreach (['Street address' => $street, 'Suburb / town' => $suburb] as $label => $value) {
    if ($value === '') {
        $errors[] = "$label is required.";
    } elseif (mb_strlen($value) > 40) {
        $errors[] = "$label must be at most 40 characters.";
    }
}

if (!array_key_exists($state, EOI_STATES)) {
    $errors[] = 'Please select a state.';
}
if (!preg_match('/^\d{4}$/', $postcode)) {
    $errors[] = 'Postcode must be exactly 4 digits.';
} elseif (array_key_exists($state, EOI_STATES) && !str_contains(EOI_STATES[$state], $postcode[0])) {
    $errors[] = "Postcode $postcode does not belong to $state.";
}

if ($email === '') {
    $errors[] = 'Email is required.';
} elseif (mb_strlen($email) > 255 || !filter_var($email, FILTER_VALIDATE_EMAIL)) {
    $errors[] = 'Email address is not valid.';
}

if ($phone === '') {
    $errors[] = 'Phone number is required.';
} elseif (!preg_match('/^\d(?: *\d)*$/', $phone) || !preg_match('/^\d{8,12}$/', str_replace(' ', '', $phone))) {
    $errors[] = 'Phone number must be 8 to 12 digits; spaces between digits are allowed.';
}

$skill_flags = array_fill_keys(EOI_SKILLS, 0);
foreach ($skills as $skill) {
    if (is_string($skill) && isset(EOI_SKILLS[$skill])) {
        $skill_flags[EOI_SKILLS[$skill]] = 1;
    }
}
if (!in_array(1, $skill_flags, true)) {
    $errors[] = 'Please select at least one skill.';
}

if (mb_strlen($other) > 2000) {
    $errors[] = 'Other skills must be at most 2000 characters.';
}

$eoi_number = null;
$db_error = false;

if (!$errors) {
    try {
        $conn = db_connect();

        $stmt = mysqli_prepare($conn, 'SELECT 1 FROM jobs WHERE job_ref = ?');
        mysqli_stmt_bind_param($stmt, 's', $job_ref);
        mysqli_stmt_execute($stmt);
        $job_exists = mysqli_stmt_get_result($stmt)->num_rows > 0;
        mysqli_stmt_close($stmt);

        if (!$job_exists) {
            $errors[] = "There is no open position with reference $job_ref.";
        } else {
            ensure_eoi_table($conn);
            $stmt = mysqli_prepare($conn,
                'INSERT INTO eoi (job_ref, first_name, last_name, dob, gender, street, suburb, state,
                                  postcode, email, phone, skill_html5, skill_css3, skill_javascript,
                                  skill_figma, skill_accessibility, other_skills)
                 VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)');
            $params = [
                $job_ref, $first_name, $last_name, $dob->format('Y-m-d'), $gender, $street, $suburb,
                $state, $postcode, $email, str_replace(' ', '', $phone), ...array_values($skill_flags),
                $other === '' ? null : $other,
            ];
            mysqli_stmt_bind_param($stmt, 'sssssssssssiiiiis', ...$params);
            mysqli_stmt_execute($stmt);
            $eoi_number = mysqli_insert_id($conn);
            mysqli_stmt_close($stmt);
        }
        mysqli_close($conn);
    } catch (mysqli_sql_exception $e) {
        $db_error = true;
    }
}

if ($errors || $db_error) {
    // Send the applicant back to the form with their answers kept.
    $_SESSION['eoi_form'] = [
        'errors' => $db_error ? ['We could not save your application right now. Please try again later.'] : $errors,
        'old'    => [
            'job_ref' => $job_ref, 'first_name' => $first_name, 'last_name' => $last_name, 'dob' => $dob_input,
            'gender' => $gender, 'street' => $street, 'suburb' => $suburb, 'state' => $state,
            'postcode' => $postcode, 'email' => $email, 'phone' => $phone, 'other_skills' => $other,
            'skills' => array_values(array_filter($skills, 'is_string')),
        ],
    ];
    header('Location: apply.php');
    exit;
}

$page_title   = 'Application received';
$page_styles  = ['apply.css'];
$current_page = 'apply.php';
?>
<?php include 'header.inc'; ?>
<?php include 'nav.inc'; ?>

<main id="main" class="stack">
  <section class="hero-copy">
    <h1>Application received</h1>
    <p>Thank you, <?= e($first_name) ?>. Your application for <?= e($job_ref) ?> has been submitted.</p>
    <p>Your EOI number is <strong class="eoi-number"><?= (int) $eoi_number ?></strong>. Please keep it for your
      records.</p>
    <p><a href="jobs.php">Back to open positions</a></p>
  </section>
</main>

<?php include 'footer.inc'; ?>
