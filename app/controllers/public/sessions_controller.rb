class Public::SessionsController < Public::ApplicationController
  allow_unauthenticated_access only: %i[ new create ]
  rate_limit to: 10, within: 3.minutes, only: :create, with: -> { redirect_to new_session_url, alert: "Try again later." }

  def new
    redirect_to root_path if authenticated_customer?
  end

  def create
    # 【処理内容1】認証を試みる
    customer = Customer.authenticate_by(params.permit(:email_address, :password))

    if customer
      # 【処理内容2】認証成功時、会員ステータスをチェック
      if customer.is_active?
        # アクティブな顧客の場合、ログイン処理を実行
        start_new_session_for customer
        redirect_to after_authentication_url
      else
        # 退会済みの顧客の場合、会員登録画面に遷移
        redirect_to new_customer_registration_path, alert: "退会済みのアカウントです。再度ご登録ください。"
      end
    else
      # 【処理内容3】認証失敗時
      redirect_to new_session_path, alert: "メールアドレスまたはパスワードが正しくありません"
    end
  end

  def destroy
    terminate_session
    redirect_to new_session_path
  end
end