Rails.application.routes.draw do
  post 'login', to: 'sessions#create'

  resources :pokemons, only: [:index, :show]

  get 'up' => 'rails/health#show', as: :rails_health_check
end
