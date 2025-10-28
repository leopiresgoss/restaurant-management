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
      next if result[:status] == "error"

      menu_item = MenuItem.find(result[:id])
      assert_equal @data_import.id, menu_item.data_import_id, "MenuItem #{menu_item.name} should have correct data_import_id"
    end
  end
end
