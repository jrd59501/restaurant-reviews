Rails.application.routes.draw do
  root "restaurants#index"

  resource :session
  resources :passwords, param: :token
  resource :registration, only: [:new, :create]

  resources :restaurants, only: [:index, :show] do
    resources :reviews, only: [:new, :create, :edit, :update, :destroy]
  end

  get "up" => "rails/health#show", as: :rails_health_check
end