require "test_helper"

class MenuItemTest < ActiveSupport::TestCase
  test "validate name presence" do
    menu_item = MenuItem.new(price: "0.0")
    assert_not menu_item.valid?
  end

  test "validate price presence" do
    menu_item = MenuItem.new(name: "Hello world")
    assert_not menu_item.valid?
  end

  test "validate price value less than zero" do
    menu_item = MenuItem.new(name: "Hello world", price: "-0.01")
    assert_not menu_item.valid?
  end

  test "accept price value equal zero" do
    menu_item = MenuItem.new(name: "Hello world", price: "0.0")
    assert menu_item.valid?
  end
end
