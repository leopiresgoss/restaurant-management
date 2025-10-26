class CreateMenuItems < ActiveRecord::Migration[8.1]
  def change
    create_table :menu_items do |t|
      t.string :name, null: false
      t.decimal :price, precision: 14, scale: 2, null: false

      t.timestamps
    end
  end
end
