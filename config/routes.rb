Rails.application.routes.draw do
  resources :reviews, except: [:index]
  resources :users, except: [:show, :edit]
  resources :orders, except: [:edit]
  resources :cartprods, except: [:index, :show, :new, :edit]
  resources :carts, except: [:index, :show, :new, :edit]
  get "shopper/index" => "shopper#index", as: 'shopper'
  get "products/image" => "products#image", as: 'image'
  #root("shopper#index", as: 'shopper')
  root("users#index")
  resources :products

  post "login" => "users#login", as: :login_user_path
  post "logout" => "users#logout", as: :logout_user_path


  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"
end
