Rails.application.routes.draw do
  get "dashboard/:student_id", to: "dashboard#show", as: :dashboard
  get "books/:id", to: "books#show", as: :book
  get "reports/:account_id/:kind", to: "reports#show", as: :report
  post "checkouts", to: "checkouts#create", as: :checkouts
  patch "progress/:id", to: "progress#update", as: :progress
  post "subscriptions/:id/cancel", to: "subscriptions#cancel", as: :cancel_subscription
  patch "enrollments/:id/advance", to: "enrollments#advance", as: :advance_enrollment

  namespace :admin do
    resources :invoices, only: :destroy
  end

  namespace :api do
    get "quotes/:invoice_id", to: "quotes#show", as: :quote
  end
end
