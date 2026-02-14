Rails.application.routes.draw do
  devise_for :users

  # Guest -> login, Logged in -> posts#index
  authenticated :user do
    root "posts#index", as: :authenticated_root
  end
  unauthenticated do
    root to: redirect("/users/sign_in")
  end

  resources :posts
  resources :contacts, only: [:index, :create, :destroy]
  resources :conversations, only: [:show, :create]
  resources :messages, only: [:create]
  resources :notifications, only: [:index, :update]

  get "/admin", to: "admin#index"
end
