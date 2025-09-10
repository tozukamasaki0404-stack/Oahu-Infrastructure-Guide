Rails.application.routes.draw do
  devise_for :users
  get 'tweets/index', to: 'tweets#index', as: :tweets_index
  get 'tweets/type', to: 'tweets#type', as: :tweets_type
  get 'tweets/log', to: 'tweets#log', as: :tweets_log
  get 'tweets/kahe', to: 'tweets#kahe', as: :tweets_kahe
  get 'tweets/waiau', to: 'tweets#waiau', as: :tweets_waiau
  get 'tweets/kawailoa', to: 'tweets#kawailoa', as: :tweets_kawailoa
  get 'tweets/kapolei', to: 'tweets#kapolei', as: :tweets_kapolei
  get 'tweets/hpower', to: 'tweets#hpower', as: :tweets_hpower
  get 'tweets/uh', to: 'tweets#uh', as: :tweets_uh
  get 'tweets/par', to: 'tweets#par', as: :tweets_par
  get 'tweets/red', to: 'tweets#red', as: :tweets_red
  get 'tweets/airgas', to: 'tweets#airgas', as: :tweets_airgas
  get 'tweets/sand', to: 'tweets#sand', as: :tweets_sand
  get 'tweets/honouliuli', to: 'tweets#honouliuli', as: :tweets_honouliuli
  get 'tweets/kane', to: 'tweets#kane', as: :tweets_kane
  get 'tweets/nu', to: 'tweets#nu', as: :tweets_nu
  get 'tweets/wai', to: 'tweets#wai', as: :tweets_wai
  get 'tweets/hc', to: 'tweets#hc', as: :tweets_hc
  get 'tweets/visitor', to: 'tweets#visitor', as: :tweets_visitor
  root 'tweets#index'
  resources :tweets do
    resources :likes, only: [:create, :destroy]
    collection do
      get :visitor   # => /tweets/visitor , helper: tweets_visitor_path
    end
  end


 
end
