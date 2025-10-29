class RestaurantDataImport
  attr_reader :menu_items_results

  def initialize(json_string, data_import_id:)
    @json_string = json_string
    @data_import_id = data_import_id
    @menu_items_results = []
  end

  def import
    payload = JSON.parse(@json_string)

    payload["restaurants"]&.each do |restaurant_payload|
      error = { message: "", entity: "" }
      restaurant_name = restaurant_payload["name"]
      restaurant = Restaurant.create(name: restaurant_name)

      unless restaurant.persisted?
        error[:message] = "Restaurant error: #{restaurant.errors.full_messages.join(",")}"
        error[:entity] = :restaurant
      end

      restaurant_payload["menus"]&.each do |menu_payload|
        menu_name = menu_payload["name"]
        menu = nil
        menu = restaurant.menus.create(name: menu_name) unless error[:entity] == :restaurant

        if menu && !menu.persisted?
          error[:message] = "Menu error: #{menu.errors.full_messages.join(",")}"
          error[:entity] = :menu
        end

        menu_payload["menu_items"]&.each do |item_payload|
          menu_item = nil
          menu_item_name = item_payload["name"]

          unless [ :restaurant, :menu ].include? error[:entity]
            menu_item = menu.menu_items.create(
              name: item_payload["name"],
              price: item_payload["price"],
              data_import_id: @data_import_id
            )
          end

          if menu_item && !menu_item.persisted?
            error[:message] = menu_item.errors.full_messages.join(",")
            error[:entity] = :menu_item
          end

          if error[:message].blank?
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
                                      error_message: error[:message],
                                      restaurant_name: restaurant_name,
                                      menu_name: menu_name,
                                      item_name: menu_item_name
                                   }
          end

          if error[:entity] == :menu_item
            error[:entity] = ""
            error[:message] = ""
          end
        end

        if error[:entity] == :menu
          error[:entity] = ""
          error[:message] = ""
        end
      end

      if error[:entity] == :restaurant
        error[:entity] = ""
        error[:message] = ""
      end
    end
  end
end
