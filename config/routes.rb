Rails.application.routes.draw do
  root "top#index"

  # ログイン関連
  get    '/login',   to: 'sessions#new'
  post   '/login',   to: 'sessions#create'
  delete '/logout',  to: 'sessions#destroy'

  resources :users, only: [:new, :create, :show, :edit, :update] do
    member do
      get 'profile_show'
      get 'profile', to: 'users#profile_edit' # プロフィール編集画面用
      patch 'profile', to: 'users#profile_update' # プロフィール更新用
    end
  end
  resources :rooms do
    collection do
      get 'search'
    end
  end
  resources :reservations, only: [:index, :new, :create, :destroy, :edit, :update]


end
