Rails.application.routes.draw do
  root "pages#home"
  
  resources :posts do
    resources :comments, only: [:create, :destroy]
    resource :like, only: [:create, :destroy]
  end
  
  devise_for :users, controllers: { passwords: 'users/passwords' }
  
  resource :profile, only: [:show, :edit, :update]
  resources :users, only: [:show]
  resources :notifications, only: [:index] do
    patch :mark_all_read, on: :collection
  end

  namespace :admin do
    root "dashboard#index"
    resources :users, only: [:index, :update, :destroy]
    resources :posts, only: [:index, :destroy]
    resources :comments, only: [:index, :destroy]
  end
end
