require "test_helper"

class MenuControllerTest < ActionDispatch::IntegrationTest
  setup do
    @menu = menus(:breakfast)
    @menu_item = menu_items(:one)
    @restaurant = restaurants(:bella_italia)
  end

  test "should get index as json" do
    get menus_url, headers: { "Accept" => "application/json" }

    assert_equal "application/json; charset=utf-8", @response.content_type
    assert_response :success

    response_data = JSON.parse(@response.body)
    breakfast_menu = response_data.find { |menu| menu["id"] == @menu.id }
    assert_equal @menu.name, breakfast_menu["name"]
    assert_equal @menu.restaurant_id, breakfast_menu["restaurant_id"]

    breakfast_menu_item = breakfast_menu["menu_items"].find { |item| item["id"] == @menu_item.id }
    assert_equal @menu_item.name, breakfast_menu_item["name"]
    assert_equal @menu_item.price.to_s, breakfast_menu_item["price"]
  end

  test "should get show" do
    get menu_url(@menu), headers: { "Accept" => "application/json" }

    assert_equal "application/json; charset=utf-8", @response.content_type
    assert_response :success

    breakfast_menu = JSON.parse(@response.body)
    assert_equal @menu.name, breakfast_menu["name"]
    assert_equal @menu.restaurant_id, breakfast_menu["restaurant_id"]

    breakfast_menu_item = breakfast_menu["menu_items"].find { |item| item["id"] == @menu_item.id }
    assert_equal @menu_item.name, breakfast_menu_item["name"]
    assert_equal @menu_item.price.to_s, breakfast_menu_item["price"]
  end

  test "should create" do
    body = {
      menu: {
        name: "Dinner",
        restaurant_id: @restaurant.id,
        menu_items_attributes: [
          {
            name: "Pasta",
            price: "5.20"
          }, {
            name: "Pizza",
            price: "8.90"
          }
        ]
      }
    }

    post menus_url, headers: { "Accept" => "application/json" }, params: body

    assert_response :created

    dinner_menu = JSON.parse(@response.body)
    assert_equal dinner_menu["name"], "Dinner"
    assert_equal dinner_menu["restaurant_id"], @restaurant.id

    menu_items = body[:menu][:menu_items_attributes]

    dinner_menu["menu_items"].each_with_index do |item, index|
      assert_equal item["name"], menu_items[index][:name]
      assert_equal BigDecimal(item["price"]), BigDecimal(menu_items[index][:price])
    end
  end

    test "should not create when not valid" do
    body = {
      menu: {
        menu_items: [
          {
            name: "Pasta",
            price: "5.20"
          }, {
            name: "Pizza",
            price: "8.90"
          }
        ]
      }
    }

    post menus_url, headers: { "Accept" => "application/json" }, params: body

    assert_response :unprocessable_entity

    error_message = JSON.parse(@response.body)
    assert_includes error_message["errors"]["name"], "can't be blank"
  end
end
