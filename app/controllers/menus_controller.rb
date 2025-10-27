class MenusController < ApplicationController
  def index
    @menus = Menu.left_outer_joins(:menu_items).all.distinct
  end

  def show
    @menu = Menu.find(params[:id].to_i)
  end

  def create
    @menu = Menu.new(menu_params)

    unless @menu.save
      render json: { errors: @menu.errors }, status: :unprocessable_entity and return
    end

    render :show, formats: [ :json ], status: :created
  end

  private

  def menu_params
    params.require(:menu).permit(:name, :restaurant_id, menu_item_ids: [], menu_items_attributes: [ :name, :price ])
  end
end
