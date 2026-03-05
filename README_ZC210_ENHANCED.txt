Notes Enhanced (Append-Only History) for Zen Cart 2.1.x

What’s improved:
- Notes are now versioned (append-only). Every save inserts a new row so history is preserved.
- Order page shows a collapsible history list (latest-first), including optional timestamp/admin name.

Install / Upgrade:
1) Backup database + files.
2) Run admin-notes/notes.sql ONLY if you do not already have the notes table.
3) If you already have notes table, run: admin-notes/notes_upgrade_zc210.sql in Admin > Tools > Install SQL Patches.
4) Upload the /admin folder contents into your admin folder.

Notes:
- If you skip the upgrade SQL, the feature still works, but history will show without timestamps/admin.
- The module will detect whether admin_id/admin_name columns exist and store them if present.


=== Email notifications (Orders only) ===
This enhanced version can email every newly added ORDER note entry.
Edit:
  admin/includes/languages/english/extra_definitions/notes_extra_definitions.php
To set:
  ADMIN_NOTES_EMAIL_ENABLED (true/false)
  ADMIN_NOTES_EMAIL_ADDRESS (recipient)

Emails are best-effort; note saving never fails if email fails.
