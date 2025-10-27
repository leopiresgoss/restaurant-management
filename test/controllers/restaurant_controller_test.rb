require "test_helper"

class RestaurantControllerTest < ActionDispatch::IntegrationTest
  setup do
    @menu = menus(:breakfast)
    @menu_item = menu_items(:coffee)
    @restaurant = restaurants(:vegan_house)
  end

  test "should get index as json" do
    get restaurants_url, headers: { "Accept" => "application/json" }

    assert_equal "application/json; charset=utf-8", @response.content_type
    assert_response :success

    response_data = JSON.parse(@response.body)
    restaurant = response_data.find { |rest| rest["id"] == @restaurant.id }

    assert_equal @restaurant.name, restaurant["name"]

    breakfast_menu = restaurant["menus"].find { |menu|  menu["id"] == @menu.id }

    breakfast_menu_item = breakfast_menu["menu_items"].find { |item| item["id"] == @menu_item.id }
    assert_equal @menu_item.name, breakfast_menu_item["name"]
    assert_equal @menu_item.price.to_s, breakfast_menu_item["price"]
  end

  test "should get show" do
    get restaurant_url(@restaurant), headers: { "Accept" => "application/json" }

    assert_equal "application/json; charset=utf-8", @response.content_type
    assert_response :success

    restaurant = JSON.parse(@response.body)
    assert_equal @restaurant.name, restaurant["name"]
    assert_equal @restaurant.id, restaurant["id"]

    breakfast_menu = restaurant["menus"].find { |menu| menu["id"] == @menu.id }
    breakfast_menu_item = breakfast_menu["menu_items"].find { |item| item["id"] == @menu_item.id }
    assert_equal @menu_item.name, breakfast_menu_item["name"]
    assert_equal @menu_item.price.to_s, breakfast_menu_item["price"]
  end

  test "should create restaurant, menu and menu items" do
    body = {
      restaurant: {
        name: "Ruby Food",
        menus_attributes: [
          {
            name: "Dinner",
            menu_items_attributes: [
              {
                name: "Baked potato",
                price: "5.20"
              }
            ]
          }
        ]
      }
    }

    post restaurants_url, headers: { "Accept" => "application/json" }, params: body

    assert_response :created

    restaurant = JSON.parse(@response.body)
    assert_equal restaurant["name"], "Ruby Food"

    dinner_menu = restaurant["menus"].first
    assert_equal dinner_menu["name"], "Dinner"

    dinner_menu_item = dinner_menu["menu_items"].first
    assert_equal dinner_menu_item["name"], "Baked potato"
    assert_equal BigDecimal(dinner_menu_item["price"]), BigDecimal("5.2")
  end


  test "should not create when not valid" do
    body = {
      restaurant: {
        menus_attributes: []
      }
    }

    post restaurants_url, headers: { "Accept" => "application/json" }, params: body

    assert_response :unprocessable_entity

    error_message = JSON.parse(@response.body)
    assert_includes error_message["errors"]["name"], "can't be blank"
  end
end
