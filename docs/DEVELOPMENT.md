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

---

## Step 2 — Items CRUD ✅

**Branch:** `feature/items`

Added full CRUD for Items nested under Lists, plus Turbo Stream toggle:
- `Item` model with `title` (required), `description`, `done` (default false), `belongs_to :list`
- `ItemsController` with new, create, edit, update, destroy, and `toggle` actions
- `toggle` flips `item.done` and responds with a Turbo Stream to update only that item row
- Each item row wrapped in `<turbo-frame id="item_<id>">` for partial page updates
- `lists/show` updated with item checklist, done/open badges, and completion progress bar
- Bootstrap 5 applied across all views: navbar, card grid on index, flash alerts
- Routes updated to nest `resources :items` under `resources :lists`

---

## Step 3 — RSpec Setup ✅

**Branch:** `feature/rspec-setup`

Added RSpec as the testing framework:
- Added `rspec-rails ~> 6.0` to the Gemfile (development/test group)
- Ran `rails generate rspec:install` to generate `.rspec`, `spec/spec_helper.rb`, and `spec/rails_helper.rb`

---

## Step 4 — Lists Tests ✅

**Branch:** `feature/tests-lists`

Added unit tests for the List model and ListsController:
- `spec/models/list_spec.rb` — validations and dependent destroy association
- `spec/requests/lists_spec.rb` — all CRUD actions (happy path and invalid params)
- 13 examples, 0 failures

---

## Step 5 — Items Tests ✅

**Branch:** `feature/tests-items`

Added unit tests for the Item model and ItemsController:
- `spec/models/item_spec.rb` — validations, default value for `done`, and association
- `spec/requests/items_spec.rb` — all CRUD actions plus `toggle` (both directions)
- 14 examples, 0 failures

---

## Step 6 — Test Coverage Pre-commit Hook ✅

**Branch:** `feature/test-coverage`

Added SimpleCov coverage reporting and a pre-commit git hook:
- Added `simplecov` gem to the Gemfile (development/test group)
- Configured SimpleCov in `spec/rails_helper.rb` with an 80% minimum coverage threshold
- Added `.githooks/pre-commit` script that runs the full test suite before each commit
- Configured git to use `.githooks/` via `git config core.hooksPath .githooks` (project-scoped only)
- Added `coverage/` to `.gitignore`

---

## Step 7 — Terminal Coverage Report ✅

**Branch:** `feature/simplecov-console`

Added `simplecov-console` to display uncovered lines directly in the terminal:
- Added `simplecov-console` gem to the Gemfile (development/test group)
- Configured SimpleCov to use both HTML and console formatters
- After each test run, a table shows file coverage, missed lines, and line numbers
