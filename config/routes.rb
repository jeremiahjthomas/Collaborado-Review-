Rails.application.routes.draw do
  get "home/index"

  # Authentication routes
  get "signup", to: "home#signup"
  match "logout", to: "sessions#destroy", via: [:get, :delete]
  
  # OAuth routes
  post "/auth/google_oauth2", to: redirect("/auth/google_oauth2")
  get "/auth/:provider/callback", to: "sessions#create"
  get "/auth/failure", to: "sessions#failure"
  
  # Dashboard
  get "dashboard", to: "dashboard#index"
  
  # Static pages
  get "about", to: "home#about"
  get "help", to: "home#help"
  get "contact", to: "home#contact"
  get "privacy", to: "home#privacy"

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
