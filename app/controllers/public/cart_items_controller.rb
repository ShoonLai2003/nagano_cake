class Public::CartItemsController < Public::ApplicationController
  def index
    @cart_items = current_customer.cart_items
    @total = 0
  end

  def create
    @cart_item = current_customer.cart_items.find_by(item_id: cart_item_params[:item_id])
  
    if @cart_item
      @cart_item.amount += cart_item_params[:amount].to_i
    else
      @cart_item = current_customer.cart_items.new(cart_item_params)
    end
  
    if @cart_item.save
      redirect_to item_path(@cart_item.item_id), notice: "カートに商品を追加しました"
    else
      redirect_to item_path(@cart_item.item_id), alert: "カートへの追加に失敗しました"
    end
  end

  def update
    @cart_item = current_customer.cart_items.find(params[:id])
  
    if @cart_item.update(cart_item_params.slice(:amount))
      redirect_to cart_items_path, notice: "数量を変更しました"
    else
      redirect_to cart_items_path, alert: "数量の変更に失敗しました"
    end
  end

  def destroy
    @cart_item = current_customer.cart_items.find(params[:id])
    @cart_item.destroy
    redirect_to cart_items_path, notice: "カートから商品を削除しました"
  end

  def destroy_all
    current_customer.cart_items.destroy_all
    redirect_to cart_items_path, notice: "カート内の商品をすべて削除しました"
  end

  private

  def cart_item_params
    params.require(:cart_item).permit(:item_id, :amount)
  end
end