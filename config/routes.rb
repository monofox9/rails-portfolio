Rails.application.routes.draw do
  # Root route - homepage
  root "pages#home"

  # Public pages
  get "about", to: "pages#about"
  get "contact", to: "pages#contact"

  # Public projects (read-only)
  resources :projects, only: [ :index, :show ]

  # Authentication routes
  resource :session, only: [ :new, :create, :destroy ]
  resources :passwords, only: [ :new, :create, :edit, :update ]

  # Admin routes (protected)
  namespace :admin do
    root "dashboard#index"
    resources :projects
    resources :skills
    resources :experiences
  end

  # Health check
  get "up" => "rails/health#show", as: :rails_health_check
end
