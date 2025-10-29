class AddDataImportRefToMenuItems < ActiveRecord::Migration[8.1]
  def change
    add_reference :menu_items, :data_import, foreign_key: true
  end
end
