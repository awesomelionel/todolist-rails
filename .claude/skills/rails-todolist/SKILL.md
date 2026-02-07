---
name: rails-todolist
description: Follows conventions for this Rails todo list app. Use when adding features, editing models/controllers/views, or when the user asks about this codebase.
---

# Rails Todolist Conventions

## Stack

- **Rails 8.1**, Ruby 3.3.1
- **SQLite** (development/test/production)
- **Turbo** + **Stimulus** (importmap, no Node)
- **Docker**: `docker compose up` for dev (volume mount); image uses Ruby 3.3.1

## Conventions

- **Models**: Keep in `app/models/`, inherit from `ApplicationRecord`. Use validations and simple scopes.
- **Controllers**: RESTful, `only:` in routes. Use `redirect_to root_path` with `notice:` / `alert:` for feedback.
- **Views**: ERB in `app/views/`, shared partials with leading underscore. Use `form_with`, `button_to`; Turbo handles submissions.
- **Routes**: Prefer `resources` with `only:`; member actions (e.g. `toggle`) when needed.
- **Styles**: Add to `app/assets/stylesheets/application.css`; no preprocessing.
- **Migrations**: Generate with `bin/rails g migration ...`; keep reversible (`change`).

## Common tasks

- **New model**: migration, model with validations, then `bin/rails db:migrate` (or `docker compose exec web ./bin/rails db:migrate`).
- **New controller/views**: controller, routes, views; optional partials and CSS.
- **Run app**: `RAILS_MASTER_KEY=$(cat config/master.key) docker compose up -d` or `bin/rails s` locally (Ruby 3.3.1).

## Where things live

- Todos: `Todo` model, `TodosController`, `app/views/todos/`, route `root "todos#index"`.
- Config: `config/routes.rb`, `config/database.yml`, `config/credentials.yml.enc` (decrypted with `RAILS_MASTER_KEY`).
