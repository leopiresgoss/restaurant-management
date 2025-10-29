class RestaurantDataImport
  attr_reader :menu_items_results

  def initialize(json_string, data_import_id:)
    @json_string = json_string
    @data_import_id = data_import_id
    @menu_items_results = []
    @error = { message: "", entity: "" }
  end

  def import
    payload = JSON.parse(@json_string)

    import_restaurants(payload: payload["restaurants"])
  end

  private

  def import_restaurants(payload:)
    payload&.each do |restaurant_payload|

      restaurant_name = restaurant_payload["name"]
      restaurant = Restaurant.create(name: restaurant_name)

      unless restaurant.persisted?
        @error[:message] = "Restaurant error: #{restaurant.errors.full_messages.join(",")}"
        @error[:entity] = :restaurant
      end

      import_menus(payload: restaurant_payload["menus"],
                   restaurant_name: restaurant_name,
                   restaurant: restaurant)

      clear_error_by_entity(:restaurant)
    end
  end

  def import_menus(payload:, restaurant_name:, restaurant:)
    payload&.each do |menu_payload|
      menu_name = menu_payload["name"]
      menu = nil
      menu = restaurant.menus.create(name: menu_name) unless @error[:entity] == :restaurant

      if menu && !menu.persisted?
        @error[:message] = "Menu error: #{menu.errors.full_messages.join(",")}"
        @error[:entity] = :menu
      end

      import_menu_items(payload: menu_payload["menu_items"],
                        restaurant_name: restaurant_name,
                        menu_name: menu_name,
                        menu: menu)

      clear_error_by_entity(:menu)
    end
  end

  def import_menu_items(payload:, restaurant_name:, menu_name:, menu:)
    payload&.each do |item_payload|
      menu_item = nil
      menu_item_name = item_payload["name"]

      unless [ :restaurant, :menu ].include? @error[:entity]
        menu_item = menu.menu_items.create(
          name: item_payload["name"],
          price: item_payload["price"],
          data_import_id: @data_import_id
        )
      end

      if menu_item && !menu_item.persisted?
        @error[:message] = menu_item.errors.full_messages.join(",")
        @error[:entity] = :menu_item
      end

      if @error[:message].blank?
        @menu_items_results << {
                                  id: menu_item.id,
                                  status: "created",
                                  restaurant_name: restaurant_name,
                                  menu_name: menu_name,
                                  item_name: menu_item_name,
                                  error_message: nil
                                }
      else
        @menu_items_results << {
                                  id: nil,
                                  status: "error",
                                  error_message: @error[:message],
                                  restaurant_name: restaurant_name,
                                  menu_name: menu_name,
                                  item_name: menu_item_name
                                }
      end

      clear_error_by_entity(:menu_item)
    end
  end

  def clear_error_by_entity(entity)
    if @error[:entity] == entity
      @error[:entity] = ""
      @error[:message] = ""
    end
  end
end
