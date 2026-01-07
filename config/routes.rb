require_relative "../lib/subdomain_constraint"

Rails.application.routes.draw do
  # Authentication (available on all domains)
  resource :session, only: [:new, :create, :destroy] do
    get :verify, on: :collection
  end

  # Health check
  get "up" => "rails/health#show", as: :rails_health_check

  # Subdomain routes (e.g., claude.md-files.com)
  constraints(SubdomainConstraint.new) do
    root "categories#show", as: :subdomain_root
    resources :md_files, path: "files" do
      member do
        get :raw
      end
    end
  end

  # Main domain routes
  root "home#index"

  # File routes for main domain
  resources :md_files, path: "files" do
    member do
      get :raw
    end
  end

  # User profiles
  resources :users, only: [:show, :edit, :update], param: :username

  # Stars
  resources :stars, only: [:create, :destroy]

  # Admin namespace
  namespace :admin do
    root "dashboard#index"
    resources :categories
    resources :md_files, only: [:index, :destroy]
  end
end
