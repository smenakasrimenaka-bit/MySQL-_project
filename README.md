# MySQL-_project# MySQL Community Server & Workbench Setup

## Versions Installed
- **MySQL Server:** 8.0.46 (Community Edition)
- **MySQL Workbench:** 26.10.0.1 (standalone MSI attempt; pending launch verification)

## Security Note
No root password or credentials are stored in this repository. Connect locally using your own environment prompt.

## Numbered Steps
1. Downloaded MySQL Community installers from the official MySQL website.
2. Installed MySQL Server (8.0.46) and verified `mysql --version` in the terminal.
3. Attempted to install MySQL Workbench via MySQL Installer and standalone MSI.
4. Created the `college` database with `students` and `enrollments` tables (foreign key relationship).
5. Inserted 5 rows into each table and executed 3 `SELECT` queries.
6. Added screenshots and documented troubleshooting fixes below.

## Problems Hit & Fixes
- **MSI Lock / Installer Failure:** MySQL Installer showed a failed state for Workbench 8.0.47. Switched to the standalone Workbench MSI from MySQL Community Downloads.
- **Wrong Download Page:** Initially landed on Linux/Enterprise tar bundles; switched to Community -> Windows -> MSI.
- **Out of Disk Space (C: Drive):** Standalone setup reported low space on `C:` (~702–738 MB free vs 1400 MB required) while `E:` had ample space (~281 GB free). Chose per-user scope / planned disk cleanup and moving large files (e.g., installers/media) to `E:`.
- **Workbench Not Opening Yet:** Pending final launch verification; SQL script is ready in `setup_college.sql`.

## Screenshots
- `screenshots/mysql-version.png`
- `screenshots/workbench-disk-space.png`
- `screenshots/college-queries.png`
