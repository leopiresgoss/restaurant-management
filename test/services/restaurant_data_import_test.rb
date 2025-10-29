require "test_helper"

class RestaurantDataImportTest < ActiveSupport::TestCase
  setup do
    @data_import = data_imports(:success_import)
  end

  test "saves menu items with data import reference" do
    json_string = File.read(Rails.root.join("test", "fixtures", "files", "success_import_data.json"))
    importer = RestaurantDataImport.new(json_string, data_import_id: @data_import.id)
    importer.import

    importer.menu_items_results.each do |result|
      menu_item = MenuItem.find(result[:id])
      assert_equal @data_import.id, menu_item.data_import_id, "MenuItem #{menu_item.name} should have correct data_import_id"
    end
  end

  test "does not create when restaurant is invalid" do
    json_string = File.read(Rails.root.join("test", "fixtures", "files", "restaurant_without_name.json"))
    importer = RestaurantDataImport.new(json_string, data_import_id: @data_import.id)

    assert_no_difference [ "Menu.count", "MenuItem.count" ] do
      importer.import
    end

    # check that errors are recorded for each menu item
    importer.menu_items_results.each do |result|
      assert_equal "error", result[:status], "Menu item #{result[:item_name]} should have error status"
      assert_not_nil result[:error_message], "Menu item #{result[:item_name]} should have an error message"
      assert_match /Restaurant error:/, result[:error_message], "Error message should indicate restaurant error"
    end
  end

  test "does not create menu items of an invalid menu" do
    json_string = File.read(Rails.root.join("test", "fixtures", "files", "menu_without_name.json"))
    importer = RestaurantDataImport.new(json_string, data_import_id: @data_import.id)

    assert_difference ({ "Restaurant.count" => 1, "Menu.count" => 1, "MenuItem.count" => 2 }) do
      importer.import
    end

    # check that errors are recorded for each menu item
    importer.menu_items_results.each do |result|
      if result[:status] == "error"
        assert_not_nil result[:error_message], "Menu item #{result[:item_name]} should have an error message"
        assert_match /Menu error:/, result[:error_message], "Error message should indicate menu error"
      end
    end
  end

  test "does not create menu items of an invalid menu item" do
    json_string = File.read(Rails.root.join("test", "fixtures", "files", "menu_item_with_repeated_name.json"))
    importer = RestaurantDataImport.new(json_string, data_import_id: @data_import.id)

    assert_difference ({ "Restaurant.count" => 1, "Menu.count" => 2, "MenuItem.count" => 2 }) do
      importer.import
    end

    # check that errors are recorded for each menu item
    importer.menu_items_results.each do |result|
      if result[:status] == "error"
        assert_not_nil result[:error_message], "Menu item #{result[:item_name]} should have an error message"
      end
    end
  end
end
