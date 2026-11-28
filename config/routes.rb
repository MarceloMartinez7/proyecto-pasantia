Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  root "contacts#index"
  resources :contacts, except: :show do
    get :confirm_destroy, on: :member
  end
end
