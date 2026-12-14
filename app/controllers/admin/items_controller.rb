class Admin::ItemsController < Admin::ApplicationController
  # 管理者側は全てログイン必須のため allow_unauthenticated_access は記述しない

  def new
    @item = Item.new
  end

  def create
    @item = Item.new(item_params)
    if @item.save
      redirect_to admin_item_path(@item), notice: "商品を登録しました"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def index
    if params[:item_name].present?
      keyword = ActiveRecord::Base.sanitize_sql_like(params[:item_name])
      @items = Item.where("name LIKE ?", "%#{keyword}%").order(:id).page(params[:page]).per(10)
    else
      @items = Item.order(:id).page(params[:page]).per(10)
    end
  end

  def show
    @item = Item.find(params[:id])
  end

  def edit
    @item = Item.find(params[:id])
  end
  
  def update
    @item = Item.find(params[:id])
    if @item.update(item_params)
      redirect_to admin_item_path(@item), notice: "商品情報を更新しました"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def item_params
    params.require(:item).permit(:image, :name, :introduction, :genre_id, :price, :is_active)
  end
end