-- Notes Enhanced Upgrade (Zen Cart 2.1.x / MariaDB 10.6+)
-- Safe to run multiple times.

-- 1) Expand 'data' to TEXT (notes often exceed 2048 chars)
ALTER TABLE notes MODIFY data TEXT NOT NULL;

-- 2) Add metadata columns (optional but recommended)
ALTER TABLE notes
  ADD COLUMN IF NOT EXISTS created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  ADD COLUMN IF NOT EXISTS admin_id INT NULL,
  ADD COLUMN IF NOT EXISTS admin_name VARCHAR(64) NULL;

-- 3) Helpful index for lookups
ALTER TABLE notes
  ADD INDEX IF NOT EXISTS idx_notes_lookup (id, table_name, note_id);
