Rails.application.routes.draw do
  resources :organizations do
    resources :workspaces do
      resources :conversations do
        resources :messages
      end
    end
  end
  get "static/unauth_home"
  get "static/post_sign_in"
  get "static/post_sign_out"
  resources :sessions, only: [ :new, :create, :destroy ]
  get "sign_in" => "sessions#new", as: "sign_in"
  get "sign_out" => "sessions#destroy", as: "sign_out"

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  get "up" => "rails/health#show", as: :rails_health_check
  root "static#unauth_home"
end
