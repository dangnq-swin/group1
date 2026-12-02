<?php /* Set $show_acknowledgement = false on pages that place it themselves. */ ?>
<?php if ($show_acknowledgement ?? true): ?>
<!-- Acknowledgement of Country -->
<aside class="country-acknowledgement" aria-label="Acknowledgement of Country">
    <p>
        <strong>Acknowledgement of Country:</strong>
        We respectfully acknowledge the Wurundjeri Woi-wurrung People
        of the Kulin Nation, who are the Traditional Owners of the lands
        on which our operations are based in Melbourne’s east, and pay
        our respects to their Elders past, present, and emerging.
        We are honoured to recognise our connection to Wurundjeri Country,
        history, culture, and spirituality, and strive to ensure that we
        create digital learning tools in a manner that respects and honours
        Aboriginal and Torres Strait Islander peoples across Australia.
    </p>
</aside>
<?php endif; ?>

<footer aria-label="Site">
    <p class="footer-note">&copy; 2026 Core Technology.</p>

    <ul class="footer-links">
        <li><a href="https://group1-cos10026.atlassian.net">Jira project</a></li>
        <li><a href="https://github.com/dangnq-swin/group1">GitHub repository</a></li>
        <li><a href="mailto:hi@coretechnology.example">hi@coretechnology.example</a></li>
        <li><a href="manage.php">Manager login</a></li>
    </ul>
</footer>

</body>
</html>
