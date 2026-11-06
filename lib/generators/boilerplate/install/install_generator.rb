require "rails/generators"

module Boilerplate
  module Generators
    class InstallGenerator < Rails::Generators::Base
      source_root File.expand_path("templates", __dir__)

      DEFAULT_NODE_VERSION = "22.22.3".freeze

      class_option :skip_auth, type: :boolean, default: false,
        desc: "Skip Devise install, User/Role/Ability models and the users/roles migrations"
      class_option :skip_project_files, type: :boolean, default: false,
        desc: "Skip Dockerfile, .node-version, config/ci.rb and .github files"

      def install_tailwind
        return if exists?("app/assets/tailwind/application.css")

        rails_command "tailwindcss:install"
      end

      def database_config
        template "config/database.yml.tt", "config/database.yml"
      end

      def solid_queue_in_development
        return if contains?("config/environments/development.rb", "solid_queue.connects_to")

        environment <<~RUBY, env: "development"
          # Run jobs through Solid Queue (bin/jobs, started by bin/dev) with its own
          # database, like production, so /jobs shows real data while developing.
          config.active_job.queue_adapter = :solid_queue
          config.solid_queue.connects_to = { database: { writing: :queue } }

        RUBY
      end

      # The engine sets the mailer host from credentials (mailer.host). The stock
      # production.rb line would override it with a placeholder, so drop it.
      def production_mailer_host
        gsub_file "config/environments/production.rb",
          /^\s*config\.action_mailer\.default_url_options = \{ host: "example\.com" \}\n/,
          "  # Mailer host comes from credentials (mailer.host), set by the boilerplate gem.\n"
      end

      def procfile_worker
        return unless exists?("Procfile.dev")
        return if contains?("Procfile.dev", "bin/jobs")

        append_to_file "Procfile.dev", "worker: bin/jobs start\n"
      end

      def bin_setup_yarn
        return unless exists?("bin/setup")
        return if contains?("bin/setup", "yarn install")

        inject_into_file "bin/setup", after: /^\s*system\("bundle check"\) \|\| system!\("bundle install"\)\n/ do
          %(  system("yarn check --check-files > /dev/null 2>&1") || system!("yarn install")\n)
        end
      end

      def project_files
        return if options[:skip_project_files]

        template "Dockerfile.tt", "Dockerfile"
        template "node-version.tt", ".node-version"
        copy_file "config/ci.rb", "config/ci.rb"
        copy_file "github/workflows/ci.yml", ".github/workflows/ci.yml"
        copy_file "github/dependabot.yml", ".github/dependabot.yml"
      end

      def auth
        return if options[:skip_auth]

        generate "devise:install" unless exists?("config/initializers/devise.rb")

        copy_file "app/models/user.rb", "app/models/user.rb"
        copy_file "app/models/role.rb", "app/models/role.rb"
        copy_file "app/models/ability.rb", "app/models/ability.rb"

        route "devise_for :users" unless contains?("config/routes.rb", "devise_for :users")

        rails_command "railties:install:migrations FROM=boilerplate"
      end

      def next_steps
        say <<~TEXT, :green

          Boilerplate installed. Next:
            bin/rails db:prepare
            bin/rails runner 'User.create!(email: "you@example.com", password: "changeme123").add_role(:admin)'
            bin/dev

          Production mail: add `mailer: { host: }` and `smtp: { address:, port:, domain:, user_name:, password: }`
          with `bin/rails credentials:edit`.
        TEXT
      end

      private

      def app_name
        Rails.application.class.module_parent_name.underscore
      end

      def ruby_version
        read(".ruby-version")&.delete_prefix("ruby-") || RUBY_VERSION
      end

      def node_version
        read(".node-version") || DEFAULT_NODE_VERSION
      end

      def exists?(path)
        File.exist?(File.join(destination_root, path))
      end

      def contains?(path, text)
        exists?(path) && File.read(File.join(destination_root, path)).include?(text)
      end

      def read(path)
        File.read(File.join(destination_root, path)).strip.presence if exists?(path)
      end
    end
  end
end
