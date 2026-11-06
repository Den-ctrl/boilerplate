require "boilerplate/version"

# Bundler.require only loads gems listed in the host app's Gemfile, not the
# gems they depend on. Require this gem's dependencies here so the host only
# needs `gem "boilerplate"`.
require "jsbundling-rails"
require "tailwindcss-rails"
require "slim-rails"
require "view_component"
require "inline_svg"
require "aasm"
require "ransack"
require "kaminari"
require "faker"
require "devise"
require "devise-encryptable"
require "devise-security"
require "cancancan"
require "rolify"
require "solid_queue"
require "solid_cache"
require "solid_cable"
require "mission_control/jobs"
require "letter_opener_web"

require "boilerplate/engine"
