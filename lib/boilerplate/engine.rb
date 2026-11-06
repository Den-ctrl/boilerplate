module Boilerplate
  # Not namespaced (no isolate_namespace): everything here is added straight
  # to the host app.
  #
  #   config/initializers/*  run in the host, before the host's own initializers
  #   config/routes.rb       draws /jobs and /letter_opener into the host routes
  #   db/migrate/*           copied into the host by `boilerplate:install`
  #                          (bin/rails railties:install:migrations FROM=boilerplate)
  class Engine < ::Rails::Engine
    engine_name "boilerplate"

    # Mailer defaults. These run before the host's config/environments/*.rb,
    # so anything set there wins.
    initializer "boilerplate.mailer_defaults", before: :load_environment_config do |app|
      mailer = app.config.action_mailer

      if Rails.env.development?
        # Preview sent emails at /letter_opener instead of delivering them.
        mailer.delivery_method = :letter_opener_web
        mailer.perform_deliveries = true
      end

      if Rails.env.production?
        # bin/rails credentials:edit
        #   mailer: { host: }
        #   smtp:   { address:, port:, domain:, user_name:, password: }
        host = app.credentials.dig(:mailer, :host)
        mailer.default_url_options = { host:, protocol: "https" } if host.present?

        smtp = app.credentials.smtp
        if smtp.present?
          mailer.delivery_method = :smtp
          mailer.raise_delivery_errors = true
          mailer.smtp_settings = {
            address: smtp[:address],
            port: smtp[:port] || 587,
            domain: smtp[:domain],
            user_name: smtp[:user_name],
            password: smtp[:password],
            authentication: :plain,
            enable_starttls_auto: true
          }
        end
      end
    end
  end
end
