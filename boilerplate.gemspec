require_relative "lib/boilerplate/version"

Gem::Specification.new do |spec|
  spec.name        = "boilerplate"
  spec.version     = Boilerplate::VERSION
  spec.authors     = [ "alden" ]
  spec.summary     = "Shared Rails setup: core gems, initializers, auth migrations and an install generator."
  spec.description = "Rails engine that brings the core gem set (Devise, Rolify, CanCanCan, Ransack, " \
                     "Kaminari, ViewComponent, Slim, Tailwind, Solid Queue, ...), their initializers, " \
                     "users/roles migrations and a `boilerplate:install` generator for app-level files."

  spec.required_ruby_version = ">= 3.3"

  spec.files = Dir["{config,db,lib}/**/*", "README.md"]
  spec.require_paths = [ "lib" ]

  # Constraints stay loose on purpose: every app using this gem has to resolve
  # against them, so tight pins here would block app-level upgrades.
  spec.add_dependency "rails", ">= 8.0", "< 9"
  spec.add_dependency "pg", ">= 1.5"

  # Frontend
  spec.add_dependency "jsbundling-rails", ">= 1.3"
  spec.add_dependency "tailwindcss-rails", ">= 4.0"
  spec.add_dependency "slim-rails", ">= 4.0"
  spec.add_dependency "view_component", ">= 3.0"
  spec.add_dependency "inline_svg", ">= 1.9"

  # Domain helpers
  spec.add_dependency "aasm", ">= 5.5"
  spec.add_dependency "ransack", ">= 4.0"
  spec.add_dependency "kaminari", ">= 1.2"
  spec.add_dependency "faker", ">= 3.0"
  spec.add_dependency "image_processing", ">= 1.2"

  # Authentication & authorization
  spec.add_dependency "devise", ">= 4.9.4"
  spec.add_dependency "devise-encryptable", ">= 0.2"
  spec.add_dependency "devise-security", ">= 0.16"
  spec.add_dependency "cancancan", ">= 3.5"
  spec.add_dependency "rolify", ">= 6.0"

  # Background jobs, cache, cable + tooling
  spec.add_dependency "solid_queue", ">= 1.0"
  spec.add_dependency "solid_cache", ">= 1.0"
  spec.add_dependency "solid_cable", ">= 3.0"
  spec.add_dependency "mission_control-jobs", ">= 1.0"
  spec.add_dependency "letter_opener_web", ">= 3.0"
end
