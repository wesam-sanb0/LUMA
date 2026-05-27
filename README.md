# LUMA

LUMA is a Django-based educational web app that helps students explore computer science topics through clear explanations, notes, likes, and saved content, while giving admins tools to manage and publish learning materials through a simple interactive platform.

This project was developed as a university group project.

# GROUP MEMBERS:
- Wesam Sanbo
- Ruaa Al-Ghamdi
- Haya Abusaq
- Imtinan Alhajri
- Kholod Al-Attas
- Mariam Barakat
- Zahra Al Thunayan

## Quick start (no PostgreSQL required)

This repository is configured to use SQLite by default so teammates can run locally without installing PostgreSQL.

1. Open terminal in `lumaGenPy/lumaGenPy`
2. Create and activate virtual environment
3. Install dependencies
4. Start server

Windows PowerShell example:

```
python -m venv .venv
.\.venv\Scripts\Activate.ps1
pip install -r requirements.txt
python manage.py runserver
```

Open: http://127.0.0.1:8000/

## Demo accounts

These seeded accounts were smoke-tested against the current SQLite database:

- Student: `noor@email.com` / `spass1`
- Admin: `haya@luma.com` / `5103`

## Seed database for teammates

The SQLite file `lumaGenPy/lumaGenPy/db.sqlite3` can be committed as a small seed database.

Recommended flow before committing:
1. Keep only demo data needed for the app pages.
2. Commit code + migrations + `db.sqlite3`.
3. Commit `seed_sqlite.sql` if you want a rebuildable SQL seed.
4. Test `python manage.py runserver` before pushing.

## Optional PostgreSQL mode

If someone wants PostgreSQL, they can set environment variables and enable it:

```
$env:USE_POSTGRES="1"
$env:DB_NAME="LumaDB3"
$env:DB_USER="postgres"
$env:DB_PASSWORD="your_password"
$env:DB_HOST="127.0.0.1"
$env:DB_PORT="5432"
python manage.py runserver
```

## Project status

The current SQLite setup was smoke-tested for these flows:

- Homepage and topic pages
- Student login and profile pages
- Admin login and admin pages
- Saved topics, liked topics, and notes APIs


