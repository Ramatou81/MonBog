
Rails.application.routes.draw do
  devise_for :users

  root 'home#index'

  # Interface publique (lecteurs / visiteurs)
  resources :articles, param: :secure_id, only: [:index, :show] do
     resources :comments, only: [:index, :create, :edit, :update, :destroy]

    member do
      post 'like', to: 'likes#create'
      delete 'like', to: 'likes#destroy'
    end
  end

  # Espace ADMIN
  namespace :admin do
    get 'dashboard', to: 'dashboard#index', as: :dashboard

    resources :accounts, only: [:new, :create, :index, :show, :edit, :update]
    resources :settings, only: [:index, :edit, :update]
    resources :users
    resources :likes, only: [:index]


    # Gestion des catégories accessible aux admins
   resources :categories

    resources :articles, param: :secure_id do
      member do
        patch :publish
      end

      resources :comments, only: [:index, :create, :edit, :update, :destroy] do
        patch :update_status, on: :member
      end
    end

    resources :comments, only: [:index, :show, :edit, :update, :destroy]
  end

  # Espace RÉDACTEUR
namespace :redacteur do
  get 'dashboard', to: 'dashboard#index', as: :dashboard

  resources :categories, only: [:index, :new, :create, :edit, :update, :destroy]

  resources :articles, param: :secure_id, only: [:index, :new, :create, :edit, :update, :destroy, :show] do
    # Imbrication des commentaires sous articles
    resources :comments, only: [:index, :create, :show, :edit, :update, :destroy] do
      patch :update_status, on: :member
    end
  end
end
end