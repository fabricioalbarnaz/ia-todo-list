# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Stack

- Ruby 3.2.2 / Rails 7.0
- SQLite3 (development & test)
- Bootstrap 5 via CDN (no Node/Yarn required)
- Turbo + Stimulus via importmap (Rails 7 defaults)
- No authentication

## Common Commands

```bash
# Setup
bundle install
rails db:create db:migrate db:seed

# Development
rails server

# Tests
rails test                        # all tests
rails test test/models/list_test.rb  # single file
rails test -n test_method_name    # single test

# Database
rails db:migrate
rails db:rollback
rails generate migration AddFieldToTable field:type

# Console
rails console
```

## Architecture

### Data model

```
List  has_many :items, dependent: :destroy
Item  belongs_to :list
```

`Item` carries `title` (string, required), `description` (text), and `done` (boolean, default false).

### Routing

```ruby
root "lists#index"
resources :lists do
  resources :items, except: [:index, :show] do
    member { patch :toggle }
  end
end
```

### Controllers

- `ListsController` — standard CRUD for lists.
- `ItemsController` — CRUD for items nested under a list, plus a `toggle` action that flips `item.done` and responds via Turbo Stream to update just that item row without a full page reload.

### Turbo integration

Each item row on `lists/show` is wrapped in a `<turbo-frame id="item_<id>">`. The toggle checkbox submits to `toggle`, which re-renders only that frame — no custom JavaScript needed.

### Views layout

- `application.html.erb` — Bootstrap 5 CDN, navbar.
- `lists/index` — responsive card grid (`row-cols-1 row-cols-md-2 row-cols-lg-3`).
- `lists/show` — item checklist with done/open badges and a completion progress bar.
- Flash messages use Bootstrap alert classes.

## Work Rules

- Always update `docs/DEVELOPMENT.md` when completing a feature step.
- Create clean commit messages and a PR for each feature.
