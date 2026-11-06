# boilerplate

Shared Rails setup as a gem: the core gem set, their initializers, auth
migrations and an install generator for app-level files.

```ruby
gem "boilerplate", github: "<you>/boilerplate", branch: "main"
```

## What the gem brings

**Gems.** One line in the app's Gemfile pulls in:
pg, jsbundling-rails, tailwindcss-rails, slim-rails, view_component, inline_svg,
aasm, ransack, kaminari, faker, image_processing, devise, devise-encryptable,
devise-security, cancancan, rolify, solid_queue, solid_cache, solid_cable,
mission_control-jobs, letter_opener_web.

**Loaded into every app automatically** (updates arrive with `bundle update boilerplate`):

- Routes: `/jobs` (Mission Control, admins only) and `/letter_opener` (development)
- Initializers: Mission Control basic auth off (Devise guards it), Active Storage blobs searchable by filename with Ransack
- Mailer defaults:
  - development: deliver to letter_opener_web
  - production: SMTP + mailer host from credentials (`smtp:` and `mailer: { host: }`), only when present

Anything set in the app's own `config/environments/*.rb` or initializers wins.

**Copied once by `bin/rails g boilerplate:install`** (the app owns them afterwards):

- `config/database.yml`: Postgres, env-driven credentials, Solid Queue DB in development, cache/queue/cable DBs in production
- Solid Queue settings in `config/environments/development.rb`
- `worker: bin/jobs start` in `Procfile.dev`, `yarn install` in `bin/setup`
- Tailwind install (if missing)
- `Dockerfile` (Ruby from `.ruby-version`, Postgres libs, Node/Yarn build stage), `.node-version`
- `config/ci.rb`, `.github/workflows/ci.yml` (Postgres, Node, `yarn audit`), `.github/dependabot.yml`
- Devise install, `User` (devise + rolify), `Role`, `Ability` (admins manage all), `devise_for :users`
- users/roles migrations

Files that already exist and differ are prompted before overwrite. Re-running
the generator is safe; injected lines are not duplicated.

## New app

```sh
rails new my_app -d postgresql -j esbuild
cd my_app
# add the gem line to Gemfile
bundle install
bin/rails g boilerplate:install
bin/rails db:prepare
bin/rails runner 'User.create!(email: "you@example.com", password: "changeme123").add_role(:admin)'
bin/dev
```

## Existing app (already has users/roles, e.g. belles)

```sh
# add the gem line, remove Gemfile lines it now covers, bundle install
bin/rails g boilerplate:install --skip-auth
```

Then delete app initializers the gem now ships (mission_control, active_storage
ransack allowlist), and review the diffs for `database.yml`, `Dockerfile` and CI.
`--skip-project-files` leaves Dockerfile/CI/.node-version alone.

## Developing the gem

```sh
bundle install
bundle exec rubocop
```

Try changes against a real app with `gem "boilerplate", path: "../boilerplate"`.
Ship engine changes (routes, initializers, engine.rb) to every app with a
version bump in `lib/boilerplate/version.rb`. New migrations reach apps when
they run `bin/rails railties:install:migrations FROM=boilerplate`.
