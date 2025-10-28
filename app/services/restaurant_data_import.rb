class RestaurantDataImport
  attr_reader :menu_items_results

  def initialize(json_string, data_import_id:)
    @json_string = json_string
    @data_import_id = data_import_id
    @menu_items_results = []
  end

  def import
    payload = JSON.parse(@json_string)

    payload["restaurants"].each do |restaurant_payload|
      restaurant = Restaurant.create(name: restaurant_payload["name"])

      restaurant_payload["menus"].each do |menu_payload|
        menu = restaurant.menus.create(name: menu_payload["name"])

        menu_payload["menu_items"].each do |item_payload|
          menu_item = menu.menu_items.create(
            name: item_payload["name"],
            price: item_payload["price"],
            data_import_id: @data_import_id
          )

          if menu_item.persisted?
            @menu_items_results << {
                                      id: menu_item.id,
                                      status: "created",
                                      restaurant_name: restaurant.name,
                                      menu_name: menu.name,
                                      item_name: menu_item.name,
                                      error_message: nil
                                    }
          else
            @menu_items_results << {
                                      id: nil,
                                      status: "error",
                                      error_message: menu_item.errors.full_messages.join(", "),
                                      restaurant_name: restaurant.name,
                                      menu_name: menu.name,
                                      item_name: item_payload["name"]
                                   }
          end
        end
      end
    end
  end
end
