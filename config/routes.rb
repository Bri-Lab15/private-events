Rails.application.routes.draw do
  devise_for :users
  root "events#index"

  resources :users, only: [ :show ]

  resources :events do
    resources :attendances, only: [ :create ]
  end

  resources :attendances, only: [ :destroy ]
end
