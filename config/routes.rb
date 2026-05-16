Rails.application.routes.draw do
  # Devise for Admins
  devise_for :admins, path: "admin", controllers: {
    sessions: "admins/sessions",
    registrations: "admins/registrations"
  }

  # Devise for Users
  devise_for :users, controllers: {
    sessions: "users/sessions",
    registrations: "users/registrations"
  }

  # Sidekiq Web UI (restricted to admins in production)
  require "sidekiq/web"
  mount Sidekiq::Web => "/sidekiq"

  # API Documentation
  mount Rswag::Ui::Engine => "/api-docs"
  mount Rswag::Api::Engine => "/api-docs"

  # Health check
  get "up" => "rails/health#show", as: :rails_health_check

  # Landing page
  root "home#index"

  # User Dashboard
  get "dashboard", to: "users/dashboard#index", as: :user_dashboard

  # User Pets
  namespace :users do
    resources :pets do
      resources :pet_vaccines, only: [ :create, :update, :destroy ]
      resources :pet_photos, only: [ :create, :destroy ] do
        member do
          patch :set_primary
        end
      end
    end
  end

  # Admin namespace
  namespace :admin, module: :backoffice do
    get 'dashboard', to: 'dashboard#index', as: :dashboard

    resources :admins
    resources :users
    resources :residences
    resources :animal_types
    resources :breeds
    resources :vaccines
    resources :pets, only: [:index, :show, :edit, :update, :destroy]
    resources :pet_vaccines, only: [:index, :edit, :update, :destroy]
  end

  # API namespace
  namespace :api do
    namespace :v1 do
      resources :pets, only: [ :index, :show ]
      resources :vaccines, only: [ :index ]
      resources :animal_types, only: [] do
        get :breeds, on: :member
      end
    end
  end
end
