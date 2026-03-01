Rails.application.routes.draw do
  root to: "meals#index"
  resources :meals, only: [:index, :show]
  # index with query: /?s=chicken or /meals?s=chicken
end