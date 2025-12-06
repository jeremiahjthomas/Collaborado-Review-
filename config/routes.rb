Rails.application.routes.draw do
  get "home/index"

  # Authentication routes
  match "logout", to: "sessions#destroy", via: [ :get, :delete ]

  # OAuth routes (let OmniAuth middleware handle the /auth/* POST)
  get "/auth/:provider/callback", to: "sessions#create"
  get "/auth/failure", to: "sessions#failure"

  # Dashboard
  get "dashboard", to: "dashboard#index"

  # Profile & initial role selection
  get "role", to: "profiles#select_role", as: :select_role
  patch "role", to: "profiles#update"
  get "profile/edit", to: "profiles#edit", as: :edit_profile
  patch "profile", to: "profiles#update"

  # Admin routes
  namespace :admin do
    resources :users, only: [ :index, :edit, :update ]
  end
  # Rewards
  get "reward", to: "rewards#show", as: :reward

  # Courses
  resources :courses do
    member do
      post :join
      delete :leave
    end
    resources :channels
  end
  # Posts routes (nested under channels for new/create)
  get "channels/:channel_id/posts/new", to: "posts#new", as: :new_channel_post
  post "channels/:channel_id/posts", to: "posts#create", as: :channel_posts

  # Posts routes (standalone for edit/update/destroy/upvote)
  resources :posts, only: [ :show, :edit, :update, :destroy ] do
    member do
      post :upvote
      delete :upvote, action: :remove_upvote
    end

    resources :comments, only: [ :create, :edit, :update, :destroy ] do
      member do
        post :upvote
        delete :upvote, action: :remove_upvote
      end
    end
  end


  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  root "home#index"
end
