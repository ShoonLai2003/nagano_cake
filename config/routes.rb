Rails.application.routes.draw do
  # 管理者用
  namespace :admin do
    # 管理者トップページ
    get '/', to: 'homes#top', as: :top

    resource :session, only: [:new, :create, :destroy]

    # ジャンル機能
    resources :genres, only: [:index, :create, :edit, :update]

    # 商品機能
    resources :items, only: [:new, :create, :index, :show, :edit, :update]

    # 会員管理機能
    resources :customers, only: [:index, :show, :edit, :update]

    # 他の管理者用ルーティング...
  end

  # 顧客用
  scope module: :public do
    # トップページ
    root 'homes#top'

    resource :session, only: [:new, :create, :destroy]

    # 会員登録
    get 'customers/sign_up', to: 'registrations#new', as: :new_customer_registration
    post 'customers', to: 'registrations#create', as: :customer_registration

    # マイページ
    get 'customers/mypage', to: 'customers#show', as: :mypage
    get 'customers/edit', to: 'customers#edit', as: :edit_customer
    patch 'customers', to: 'customers#update', as: :customer

    # 退会機能
    get 'customers/unsubscribe', to: 'customers#unsubscribe', as: :unsubscribe
    patch 'customers/withdraw', to: 'customers#withdraw', as: :withdraw

    # 商品機能
    resources :items, only: [:index, :show]

    # カート機能
    resources :cart_items, only: [:index, :create, :update, :destroy] do
      collection do
        delete :destroy_all
      end
    end

    # 配送先機能
    resources :addresses, only: [:index, :create, :edit, :update, :destroy]

    # 他の顧客用ルーティング...
  end
end