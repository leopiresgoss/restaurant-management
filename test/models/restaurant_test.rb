require "test_helper"

class RestaurantTest < ActiveSupport::TestCase
  test "should be valid with valid attributes" do
    restaurant = Restaurant.new(name: "The Sushi House")
    assert restaurant.valid?
  end

  test "should validate name presence" do
    restaurant = Restaurant.new
    assert_not restaurant.valid?
  end
end
