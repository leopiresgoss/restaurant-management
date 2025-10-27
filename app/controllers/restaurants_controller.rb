class RestaurantsController < ApplicationController
  def index
    @restaurants = Restaurant.includes(menus: [ :menu_items ]).all
  end

  def show
    @restaurant = Restaurant.find(params[:id].to_i)
  end

  def create
    @restaurant = Restaurant.new(restaurant_params)

    unless @restaurant.save
      render json: { errors: @restaurant.errors }, status: :unprocessable_entity and return
    end

    render :show, formats: [ :json ], status: :created
  end

  private

  def restaurant_params
    params.require(:restaurant).permit(
        :name,
        menus_attributes: [
          :name,
          menu_items_attributes: [
            :name,
            :price
          ]
        ]
      )
  end
end
