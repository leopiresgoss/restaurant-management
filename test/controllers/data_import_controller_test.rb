require "test_helper"

class DataImportsControllerTest < ActionDispatch::IntegrationTest
  test "should process uploaded file" do
    data_import_body = {
      file: fixture_file_upload("restaurant.json", "application/json")
    }

    post data_imports_url, params: { data_import: data_import_body }

    assert_response :success
  end
end
