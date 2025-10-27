require "test_helper"

class MenuItemTest < ActiveSupport::TestCase
  def setup
    @menu = menus(:breakfast)
  end

  test "validate name presence" do
    menu_item = MenuItem.new(price: "0.0", menus: [ @menu ])
    assert_not menu_item.valid?
  end

  test "validate price presence" do
    menu_item = MenuItem.new(name: "Hello world", menus: [ @menu ])
    assert_not menu_item.valid?
  end

  test "validate price value less than zero" do
    menu_item = MenuItem.new(name: "Hello world", price: "-0.01", menus: [ @menu ])
    assert_not menu_item.valid?
  end

  test "accept price value equal zero" do
    menu_item = MenuItem.new(name: "Hello world", price: "0.0", menus: [ @menu ])
    assert menu_item.valid?
  end

  test "should not accept repeated name" do
    other_menu_item = menu_items(:coffee)

    menu_item = MenuItem.new(name: other_menu_item.name, price: "0.01", menus: [ @menu ])
    assert_not menu_item.valid?
  end
end
