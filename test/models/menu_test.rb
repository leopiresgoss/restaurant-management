require "test_helper"

class MenuTest < ActiveSupport::TestCase
  test "validate name presence" do
    menu = Menu.new

    assert_not menu.valid?
  end
end
