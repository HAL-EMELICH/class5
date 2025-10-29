Rails.application.routes.draw do
  get "likes/create"
  get "likes/destroy"
  
  resources :tweets, only: [:create, :show, :destroy]
  resources :likes, only: [:create, :destroy]
  
  get "tweets/create"
  get "users/new"
  get "users/create"
  get "top/main"
  get "sessions/new"
  get "sessions/create"
  get "sessions/destroy"
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check
  get 'login', to: 'sessions#new'
  post 'login', to: 'sessions#create'
  delete 'logout', to: 'sessions#destroy'
  
  # ユーザー登録画面の表示 (GET /signup)
  get 'signup', to: 'users#new'
  
  # ユーザー登録処理の実行 (POST /users)
  post 'users', to: 'users#create' # 登録処理自体は RESTful に 'users' で
  
  # ログイン・ログアウトのルートは維持
  get 'login', to: 'sessions#new'
  post 'login', to: 'sessions#create'
  delete 'logout', to: 'sessions#destroy'
  
  post 'tweets', to: 'tweets#create'

  root 'top#main'
  
  # トップページ (トップページは 'root 'sessions#new' で維持している前提)
end
