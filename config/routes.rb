Rails.application.routes.draw do
  get 'about', to: 'hub#about', as: :about
    get 'debug_wallet_status', to: 'home#debug_wallet_status'
    post 'claim_score', to: 'home#claim_score'
  post "final_dungeon/enter_boss_fight_cal", to: "final_dungeon#enter_boss_fight_cal", as: :enter_boss_fight_cal_final_dungeon
  get 'training_room', to: 'training_room#show', as: :training_room
    post 'wallet/withdraw_signature', to: 'wallet#withdraw_signature'
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Home page with MetaMask integration
  root "home#index"
  get "play", to: "home#play_game"
  get "use_test_character", to: "home#use_test_character"
  post "gacha/purchase", to: "gacha#purchase", as: :gacha_purchase
  get "final_dungeon/select_boss", to: "final_dungeon#select_boss", as: :select_boss_final_dungeon
  
  # MetaMask wallet endpoints
  post "connect_wallet", to: "home#connect_wallet"
  post "disconnect_wallet", to: "home#disconnect_wallet"
  get "wallet_status", to: "home#wallet_status"

  # Dashboard routes
  get "dashboard", to: "dashboard#index"
  get "dashboard/mining_stats", to: "dashboard#mining_stats"
  post "dashboard/submit_block", to: "dashboard#submit_block"

  # Leaderboard routes
  get "leaderboard", to: "leaderboard#index"
  get "leaderboard/top_miners", to: "leaderboard#top_miners"

  # Wallet routes
  get "wallet", to: "wallet#index"
  get "wallet/balance", to: "wallet#balance"
  get "wallet/latest_balance", to: "wallet#latest_balance"
  post "wallet/withdraw", to: "wallet#withdraw"
  get "wallet/transactions", to: "wallet#transactions"

  # Character routes
  resources :characters, only: [:new, :create, :show] do
    # ...existing code...
  end

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
end
