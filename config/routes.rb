Rails.application.routes.draw do
  get "sessions/new"
  get "sessions/create"
  get "sessions/destroy"
  get "users/show"
  get "gossips/show"
  get "show/show"
  root "index#index"
  get "landing", to: "landing#landing"
  get "contact", to: "contact#contact"
  get "team", to: "team#team"
  
  get "up" => "rails/health#show", as: :rails_health_check

 resources :gossips
 resources :users
 resources :cities, only: [:show]
 resources :comments
 resources :gossips do
 resources :comments, only: [:create, :edit, :update, :destroy]
  end
 resources :sessions, only: [:new, :create, :destroy]
end
