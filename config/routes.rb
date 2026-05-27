Rails.application.routes.draw do
  root "home#index"

  resources :prospects, only: [ :index, :new, :create, :edit, :update, :destroy ]

  namespace :api do
    resources :prospects, only: [ :index, :show, :create ]
  end
end
