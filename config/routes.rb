# Routes the gem adds to the host app. The host keeps its own `devise_for :users`
# (from `rails g devise User`); drawing it here too would clash on route names.
Rails.application.routes.draw do
  # Solid Queue dashboard, admins only.
  authenticate :user, ->(user) { user.has_role?(:admin) } do
    mount MissionControl::Jobs::Engine, at: "/jobs"
  end

  # Preview sent emails in the browser.
  mount LetterOpenerWeb::Engine, at: "/letter_opener" if Rails.env.development?
end
