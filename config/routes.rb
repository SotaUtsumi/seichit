Rails.application.routes.draw do
  devise_for :admins
  devise_for :users

  root to: 'homes#top'
  get 'about' => 'homes#about', as: 'about'

  get 'mypage' => 'users#mypage', as: 'mypage'
  resources :users, only: [:show, :edit, :update, :destroy]

  get "up" => "rails/health#show", as: :rails_health_check

  resources :spots
end
