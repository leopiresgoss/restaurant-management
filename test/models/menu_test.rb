require "test_helper"

class MenuTest < ActiveSupport::TestCase
  setup do
    @restaurant = restaurants(:bella_italia)
  end

  test "should validate name presence" do
    menu = Menu.new(restaurant: @restaurant)

    assert_not menu.valid?
  end

  test "should validate restaurant presence" do
    menu = Menu.new(name: "Hello menu")

    assert_not menu.valid?
  end

  test "should create when is valid" do
    menu = Menu.new(restaurant: @restaurant, name: "Hello menu")

    assert menu.valid?

    assert_difference("Menu.count", 1) do
      menu.save
    end
  end
end
