# Boilerplate

Rails starter with the gems, Bundler and Yarn setup shared across projects.

## Stack

- Ruby 4.0.5 (`.ruby-version`), Node 22 + Yarn 1 (`.node-version`)
- Rails 8.1, PostgreSQL, Propshaft
- JavaScript: esbuild via jsbundling-rails, Turbo + Stimulus
- CSS: Tailwind v4 via tailwindcss-rails
- Views: Slim (slim-rails), ViewComponent, inline_svg
- Auth: Devise (+ devise-encryptable, devise-security), Rolify roles, CanCanCan abilities
- Data: Ransack search, Kaminari pagination, AASM state machines, Faker
- Background: Solid Queue / Cache / Cable, Mission Control at `/jobs` (admins only)
- Mail in development: letter_opener_web at `/letter_opener`
- Deploy: Kamal + Thruster, Dockerfile builds JS/CSS in a Node stage

## Setup

```sh
bin/setup          # bundle install, yarn install, db:prepare, then starts bin/dev
bin/dev            # web + esbuild watch + tailwind watch + Solid Queue worker
```

Postgres defaults: `postgres` / `password` on `localhost:5432`. Override with
`POSTGRES_USER`, `POSTGRES_PASSWORD`, `DB_HOST`, `DB_PORT`, `POSTGRES_DB` (production).

## Starting a new project from this

1. Copy the repo, then rename `Boilerplate` / `boilerplate` in `config/application.rb`,
   `config/database.yml`, `config/deploy.yml` and `package.json`.
2. Delete `config/master.key` and `config/credentials.yml.enc`, then run
   `bin/rails credentials:edit` to make new ones. Add `mailer:` and `smtp:` keys
   (see `config/environments/production.rb`).
3. Set `config.mailer_sender` in `config/initializers/devise.rb`.

## Checks

```sh
bin/ci             # rubocop, bundler-audit, yarn audit, brakeman, tests
```
