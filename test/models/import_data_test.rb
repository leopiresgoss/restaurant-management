require "test_helper"

class DataImportTest < ActiveSupport::TestCase
  test "import data from valid JSON file" do
    data_import = DataImport.new
    file_path = Rails.root.join("test/fixtures/files/restaurant.json")

    assert_difference "DataImport.count", 1 do
      data_import.file.attach(io: File.open(file_path), filename: "restaurant.json", content_type: "application/json")
      data_import.save!
    end
  end
end
