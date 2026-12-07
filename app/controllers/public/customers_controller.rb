class Public::CustomersController < Public::ApplicationController
  def show
    @customer = current_customer
  end

  def edit
    @customer = current_customer
  end

  def update
    @customer = current_customer
    if @customer.update(customer_params)
      redirect_to mypage_path, notice: "会員情報を更新しました"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def unsubscribe
  end

  def withdraw
    @customer = current_customer

    if @customer.update(is_active: false)
      terminate_session
      redirect_to root_path, notice: "退会処理が完了しました"
    else
      redirect_to unsubscribe_path, alert: "退会処理に失敗しました"
    end
  end

private

  def customer_params
    params.require(:customer).permit(:last_name, :first_name, :last_name_kana, :first_name_kana, :postal_code, :address, :telephone_number, :email_address)
  end
end