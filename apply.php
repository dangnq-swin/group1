<?php
$page_title   = 'Apply';
$page_styles  = ['apply.css'];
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

  <form action="https://mercury.swin.edu.au/itread/process.php" method="post" novalidate>
    <h2>Your details</h2>

    <div class="form-grid">
      <!-- Job Reference Number -->
      <div class="field">
        <label for="job-ref">JOB REFERENCE NUMBER <span class="req">*</span></label>
        <input type="text" id="job-ref" name="job_ref" required pattern="[A-Za-z0-9]{5}" placeholder="A1B2C">
      </div>

      <!-- Date of Birth -->
      <div class="field">
        <label for="dob">DATE OF BIRTH <span class="req">*</span></label>
        <input type="text" id="dob" name="dob" placeholder="dd/mm/yyyy" required pattern="\d{2}/\d{2}/\d{4}">
      </div>

      <!-- First Name -->
      <div class="field">
        <label for="first-name">FIRST NAME <span class="req">*</span></label>
        <input type="text" id="first-name" name="first_name" placeholder="Độ " maxlength="20" required
          pattern="[A-Za-z]+">
      </div>

      <!-- Last Name -->
      <div class="field">
        <label for="last-name">LAST NAME <span class="req">*</span></label>
        <input type="text" id="last-name" name="last_name" placeholder="Mixi " maxlength="20" required
          pattern="[A-Za-z]+">
      </div>

      <!-- Gender -->
      <fieldset class="field field--full">
        <legend>GENDER <span class="req">*</span></legend>
        <div class="choice-row">
          <label class="choice">
            <input type="radio" name="gender" value="female" required> Female
          </label>
          <label class="choice">
            <input type="radio" name="gender" value="male"> Male
          </label>
          <label class="choice">
            <input type="radio" name="gender" value="non-binary"> Non-binary
          </label>
          <label class="choice">
            <input type="radio" name="gender" value="prefer-not-to-say"> Prefer not to say
          </label>
        </div>
      </fieldset>

      <!-- Street Address -->
      <div class="field field--full">
        <label for="street">STREET ADDRESS <span class="req">*</span></label>
        <input type="text" id="street" name="street" placeholder="455 George St" maxlength="40" required>
      </div>

      <!-- Suburb / Town -->
      <div class="field">
        <label for="suburb">SUBURB / TOWN <span class="req">*</span></label>
        <input type="text" id="suburb" name="suburb" placeholder="Sydney" maxlength="40" required>
      </div>

      <!-- State -->
      <div class="field">
        <label for="state">STATE <span class="req">*</span></label>
        <select id="state" name="state" required>
          <option value="" disabled selected>Select a state...</option>
          <option value="VIC">VIC</option>
          <option value="NSW">NSW</option>
          <option value="QLD">QLD</option>
          <option value="NT">NT</option>
          <option value="WA">WA</option>
          <option value="SA">SA</option>
          <option value="TAS">TAS</option>

          <option value="ACT">ACT</option>
        </select>
      </div>

      <!-- Postcode -->
      <div class="field">
        <label for="postcode">POSTCODE <span class="req">*</span></label>
        <input type="text" id="postcode" name="postcode" placeholder="2000 " required pattern="\d{4}">
      </div>

      <!-- Email -->
      <div class="field">
        <label for="email">EMAIL <span class="req">*</span></label>
        <input type="email" id="email" name="email" placeholder="name@example.com" required>
      </div>

      <!-- Phone Number -->
      <div class="field field--full">
        <label for="phone">PHONE NUMBER <span class="req">*</span></label>
        <input type="tel" id="phone" name="phone" placeholder="113" required pattern="[\d\s]{8,12}">
      </div>

      <!-- Skills Checklist -->
      <fieldset class="field field--full">
        <legend>SKILLS <span class="req">*</span></legend>
        <div class="choice-row">
          <label class="choice">
            <input type="checkbox" name="skills[]" value="HTML5"> HTML5
          </label>
          <label class="choice">
            <input type="checkbox" name="skills[]" value="CSS3"> CSS3
          </label>
          <label class="choice">
            <input type="checkbox" name="skills[]" value="JavaScript"> JavaScript
          </label>
          <label class="choice">
            <input type="checkbox" name="skills[]" value="Figma"> Figma
          </label>
          <label class="choice">
            <input type="checkbox" name="skills[]" value="Accessibility"> Accessibility
          </label>
        </div>
      </fieldset>

      <!-- Other Skills -->
      <div class="field field--full">
        <label for="other-skills">OTHER SKILLS</label>
        <textarea id="other-skills" name="other_skills"
          placeholder="Please list any skills you have if you think they are valuable for us..."></textarea>
      </div>
    </div>

    <!-- Buttons -->
    <div class="btn-row">
      <button type="submit">Submit application</button>
      <button type="reset">Clear form</button>
    </div>

    <p class="form-note" style="margin-top: 0.8rem;">Fields marked <span class="req">*</span> are required.</p>
  </form>
</main>

<?php include 'footer.inc'; ?>
