Rails.application.routes.draw do
  devise_for :users, controllers: { registrations: 'users/registrations' }
  
  root 'home#index'
  
  resources :posts do
    resources :comments, only: [:create, :destroy]
    member do
      post :like
      delete :unlike
    end
  end
  
  resources :users, only: [:show, :edit, :update] do
    member do
      post :follow
      delete :unfollow
    end
  end
  
  get '/explore', to: 'explore#index'
  get '/:username', to: 'users#show', as: :profile
end