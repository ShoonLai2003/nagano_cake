class Public::ItemsController < Public::ApplicationController
  allow_unauthenticated_access only: %i[ index show ]

  def index
    if params[:genre_name].present?
      @items = Item.where(is_active: true).joins(:genre)
                   .where(genres: { name: params[:genre_name] }).order(:id).page(params[:page]).per(8)
  
    elsif params[:item_name].present?
      keyword = ActiveRecord::Base.sanitize_sql_like(params[:item_name])
      @items = Item.where(is_active: true)
                   .where("name LIKE ?", "%#{keyword}%").order(:id).page(params[:page]).per(8)
  
    else
      @items = Item.where(is_active: true).order(:id).page(params[:page]).per(8)
    end
  end

  def show
    @item = Item.where(is_active: true).find(params[:id])
    @cart_item = CartItem.new
  end
end