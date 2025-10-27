require "test_helper"

class MenuMenuItemTest < ActiveSupport::TestCase
  setup do
    @menu = menus(:breakfast)
    @menu_item = MenuItem.new(name: "Boiled eggs", price: "0.05")
  end

  test "should create a menu_menu_item when valid" do
    menu_menu_item = MenuMenuItem.new(menu: @menu, menu_item: @menu_item)

    assert menu_menu_item.valid?

    assert_difference("MenuMenuItem.count", 1) do
      menu_menu_item.save
    end
  end

  test "should not create a menu_menu_item without menu" do
    menu_menu_item = MenuMenuItem.new(menu_item: @menu_item)

    assert_not menu_menu_item.valid?
  end

  test "should not create a menu_menu_item without menu_item" do
    menu_menu_item = MenuMenuItem.new(menu: @menu)

    assert_not menu_menu_item.valid?
  end

  test "should not create when MenuItem is in another Menu from different restaurant" do
    other_restaurant = Restaurant.create(name: "Other Restaurant")
    other_menu = other_restaurant.menus.create(name: "Other Menu")
    menu_item = menu_items(:pancakes)

    menu_menu_item = MenuMenuItem.new(menu: other_menu, menu_item: menu_item)

    assert_not menu_menu_item.valid?
    assert_includes menu_menu_item.errors[:base], "Menu item can only be added to menus from the same restaurant"
  end
end
