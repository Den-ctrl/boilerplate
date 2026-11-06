Rails.application.routes.draw do
  devise_for :users

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  get "up" => "rails/health#show", as: :rails_health_check

  # Solid Queue dashboard, admins only.
  authenticate :user, ->(user) { user.has_role?(:admin) } do
    mount MissionControl::Jobs::Engine, at: "/jobs"
  end

  # Preview sent emails in the browser.
  mount LetterOpenerWeb::Engine, at: "/letter_opener" if Rails.env.development?

  # Defines the root path route ("/")
  # root "posts#index"
end
