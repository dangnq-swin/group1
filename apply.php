<?php
require_once 'eoi.inc';

start_session();

$form = $_SESSION['eoi_form'] ?? ['errors' => [], 'old' => []];
unset($_SESSION['eoi_form']);
$errors = $form['errors'];
$old = $form['old'];
if (!isset($old['job_ref']) && is_string($_GET['job_ref'] ?? null)) {
  $old['job_ref'] = strtoupper($_GET['job_ref']);
}
$old_skills = $old['skills'] ?? [];

$value = fn(string $name): string => e($old[$name] ?? '');

try {
  $conn = db_connect();
  $jobs = mysqli_fetch_all(mysqli_query($conn, 'SELECT job_ref, title FROM jobs ORDER BY title'), MYSQLI_ASSOC);
  mysqli_close($conn);
} catch (mysqli_sql_exception $e) {
  $jobs = [];
}

$page_title = 'Apply';
$page_styles = ['apply.css'];
$current_page = 'apply.php';
?>
<?php include 'header.inc'; ?>
<?php include 'nav.inc'; ?>

<main id="main" class="stack">
  <section class="hero-copy">
    <h1>Apply for a role</h1>
    <p>If you're interested in our job opportunities, please fill out the form below. All fields are required except
      “Other
      skills”.</p>
  </section>

  <?php if ($errors): ?>
    <section class="form-errors" role="alert" aria-labelledby="errors-heading">
      <h2 id="errors-heading">Please fix the following and submit again</h2>
      <ul>
        <?php foreach ($errors as $error): ?>
          <li><?= e($error) ?></li>
        <?php endforeach; ?>
      </ul>
    </section>
  <?php endif; ?>

  <form action="process_eoi.php" method="post" novalidate>
    <h2>Your details</h2>

    <div class="form-grid">
      <!-- Job Reference Number -->
      <div class="field">
        <label for="job-ref">JOB REFERENCE NUMBER <span class="req">*</span></label>
        <select id="job-ref" name="job_ref" required>
          <option value="" <?= isset($old['job_ref']) ? '' : ' selected' ?>>Select a position...</option>
          <?php foreach ($jobs as $job): ?>
            <option value="<?= e($job['job_ref']) ?>" <?= ($old['job_ref'] ?? '') === $job['job_ref'] ? ' selected' : '' ?>>
              <?= e($job['job_ref'] . ': ' . $job['title']) ?>
            </option>
          <?php endforeach; ?>
        </select>
      </div>

      <!-- Date of Birth -->
      <div class="field">
        <label for="dob">DATE OF BIRTH <span class="req">*</span></label>
        <input type="text" id="dob" name="dob" value="<?= $value('dob') ?>" placeholder="dd/mm/yyyy" required
          pattern="\d{2}/\d{2}/\d{4}">
      </div>

      <!-- First Name -->
      <div class="field">
        <label for="first-name">FIRST NAME <span class="req">*</span></label>
        <input type="text" id="first-name" name="first_name" value="<?= $value('first_name') ?>" placeholder="Độ "
          maxlength="20" required pattern="\p{L}+(?:[ '’\-]\p{L}+)*">
      </div>

      <!-- Last Name -->
      <div class="field">
        <label for="last-name">LAST NAME <span class="req">*</span></label>
        <input type="text" id="last-name" name="last_name" value="<?= $value('last_name') ?>" placeholder="Mixi "
          maxlength="20" required pattern="\p{L}+(?:[ '’\-]\p{L}+)*">
      </div>

      <!-- Gender -->
      <fieldset class="field field--full">
        <legend>GENDER <span class="req">*</span></legend>
        <div class="choice-row">
          <?php foreach (EOI_GENDERS as $key => $label): ?>
            <label class="choice">
              <input type="radio" name="gender" value="<?= $key ?>" <?= ($old['gender'] ?? '') === $key ? ' checked' : '' ?>
                required> <?= $label ?>
            </label>
          <?php endforeach; ?>
        </div>
      </fieldset>

      <!-- Street Address -->
      <div class="field field--full">
        <label for="street">STREET ADDRESS <span class="req">*</span></label>
        <input type="text" id="street" name="street" value="<?= $value('street') ?>" placeholder="455 George St"
          maxlength="40" required>
      </div>

      <!-- Suburb / Town -->
      <div class="field">
        <label for="suburb">SUBURB / TOWN <span class="req">*</span></label>
        <input type="text" id="suburb" name="suburb" value="<?= $value('suburb') ?>" placeholder="Sydney" maxlength="40"
          required>
      </div>

      <!-- State -->
      <div class="field">
        <label for="state">STATE <span class="req">*</span></label>
        <select id="state" name="state" required>
          <option value="" <?= isset($old['state']) ? '' : ' selected' ?>>Select a state...</option>
          <?php foreach (array_keys(EOI_STATES) as $state): ?>
            <option value="<?= $state ?>" <?= ($old['state'] ?? '') === $state ? ' selected' : '' ?>><?= $state ?></option>
          <?php endforeach; ?>
        </select>
      </div>

      <!-- Postcode -->
      <div class="field">
        <label for="postcode">POSTCODE <span class="req">*</span></label>
        <input type="text" id="postcode" name="postcode" value="<?= $value('postcode') ?>" placeholder="2000 " required
          pattern="\d{4}">
      </div>

      <!-- Email -->
      <div class="field">
        <label for="email">EMAIL <span class="req">*</span></label>
        <input type="email" id="email" name="email" value="<?= $value('email') ?>" placeholder="name@example.com"
          required>
      </div>

      <!-- Phone Number -->
      <div class="field field--full">
        <label for="phone">PHONE NUMBER <span class="req">*</span></label>
        <input type="tel" id="phone" name="phone" value="<?= $value('phone') ?>" placeholder="113" required
          pattern="\d(?: *\d){7,}">
      </div>

      <!-- Skills Checklist -->
      <fieldset class="field field--full">
        <legend>SKILLS <span class="req">*</span></legend>
        <div class="choice-row">
          <?php foreach (array_keys(EOI_SKILLS) as $skill): ?>
            <label class="choice">
              <input type="checkbox" name="skills[]" value="<?= $skill ?>" <?= in_array($skill, $old_skills, true) ? ' checked' : '' ?>>
              <?= $skill ?>
            </label>
          <?php endforeach; ?>
        </div>
      </fieldset>

      <!-- Other Skills -->
      <div class="field field--full">
        <label for="other-skills">OTHER SKILLS</label>
        <textarea id="other-skills" name="other_skills"
          placeholder="Please list any skills you have if you think they are valuable for us..."><?= $value('other_skills') ?></textarea>
      </div>
    </div>

    <!-- Buttons -->
    <div class="btn-row">
      <button type="submit">Submit application</button>
      <!-- A link, not type="reset": reset would restore the refilled answers instead of clearing them. -->
      <a class="button" href="apply.php">Clear form</a>
    </div>

    <p class="form-note" style="margin-top: 0.8rem;">Fields marked <span class="req">*</span> are required.</p>
  </form>
</main>

<?php include 'footer.inc'; ?>