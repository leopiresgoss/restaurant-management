require "test_helper"

class DataImportsControllerTest < ActionDispatch::IntegrationTest
  test "process uploaded file and list menu items when created" do
    data_import_body = {
      file: fixture_file_upload("success_import_data.json", "application/json")
    }

    post data_imports_url, params: { data_import: data_import_body }

    assert_response :success

    response_data = JSON.parse(@response.body)

    response_data["menu_items"].each do |menu_item|
      assert menu_item["id"].present?
      assert menu_item["status"] == "created"
      assert menu_item["restaurant_name"].present?
      assert menu_item["menu_name"].present?
      assert menu_item["item_name"].present?
      assert_nil menu_item["error_message"]
    end
  end
end
