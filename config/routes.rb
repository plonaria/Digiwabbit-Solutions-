Rails.application.routes.draw do
  mount Rswag::Ui::Engine => '/api-docs'
  mount Rswag::Api::Engine => '/api-docs'
 
  root to: 'shortened_urls#new'
  resources :shortened_urls, only: [:new, :create, :show]
  get '/:short_code', to: 'shortened_urls#show', as: :short
  
  namespace :api do
    resources :shortened_urls, only: [:create]
  end
end
