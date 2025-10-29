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

  test "reject import data from invalid file type" do
    data_import = DataImport.new
    file_path = Rails.root.join("test/fixtures/files/invalid_file.txt")

    data_import.file.attach(io: File.open(file_path), filename: "invalid_file.txt", content_type: "text/plain")

    assert_not data_import.save
    assert_includes data_import.errors.full_messages, "File must be a JSON file"
  end
end
