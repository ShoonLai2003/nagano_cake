class Public::ItemsController < Public::ApplicationController
  allow_unauthenticated_access only: %i[ index show ]

  def index
    @items = Item.all
  end

  def show
    @item = Item.find(params[:id])
  end
end