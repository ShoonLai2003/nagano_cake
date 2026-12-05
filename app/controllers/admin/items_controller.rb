class Admin::ItemsController < Admin::ApplicationController
  # 管理者側は全てログイン必須のため allow_unauthenticated_access は記述しない

  def index
    @items = Item.all
  end

  def show
    @item = Item.find(params[:id])
  end
end