Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check
  resource :session, only: [ :new, :create, :destroy ]
  get "auth/authentik", to: "sessions#authentik", as: :authentik_login
  get "auth/callback", to: "sessions#callback", as: :authentik_callback
  resource :settings, only: [ :edit, :update ]
  resources :ceremony_schedules, only: [ :index, :new, :create, :edit, :update, :destroy ] do
    collection do
      get :export
    end
  end
  resources :overseas_chobatsu_entries, only: [ :index ] do
    collection do
      patch :bulk_update
      patch :update_assignments
      post :auto_fill_assignments
      post :reset_assignments
      get :export
    end
  end
  resources :ceremony_schedule_allocations, only: [ :create, :update ] do
    collection do
      post :distribute_shortfall
      post :undo_distribution
    end
  end
  resources :users, only: [ :index, :new, :create, :edit, :update ]
  resources :regions, only: [ :index, :edit, :update ]
  resources :events, only: [ :index, :new, :create, :edit, :update, :destroy ] do
    resources :event_details, only: [ :index, :edit, :update ]
  end
  resources :fellowships, only: [ :index, :new, :create, :edit, :update ] do
    collection do
      post :sync
      patch :bulk_update_enabled
    end
  end
  root "chobatsu_reports#index"
  resources :chobatsu_reports, only: [ :index, :new, :create, :edit, :update, :destroy ] do
    collection do
      get :export
      get :submission_export
      get :summary
      get :serial_number_conflicts
    end
  end
end
