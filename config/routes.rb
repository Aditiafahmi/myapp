Rails.application.routes.draw do
  resources :users, only: [:index, :create, :destroy]
  
  post '/newsletter/:id/send', to: 'newsletters#send_newsletter'
  
  resources :newsletters, only: [:create]
end