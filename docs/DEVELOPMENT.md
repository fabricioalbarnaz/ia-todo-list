# Development Log

Step-by-step record of building the To Do Lists Rails application.

---

## Step 0 — Base Rails Setup ✅

**Branch:** `main` (direct commit)
**Commit:** `9e71d37`

Created a new Rails 7.0 application with:
- SQLite3 as the database
- Importmap for JavaScript (no Node/Yarn required)
- Turbo + Stimulus (Hotwire) for reactive UI
- Base project structure and configuration

---

## Step 1 — Lists CRUD ✅

**Branch:** `feature/lists`
**Commit:** `24d2086`

Added full CRUD for Lists:
- `List` model with `name` (required) and `has_many :items, dependent: :destroy`
- `ListsController` with index, show, new, create, edit, update, destroy
- Views: index (card grid), show, new, edit, shared form partial
- Root route pointing to `lists#index`
- Migration and schema for the `lists` table
