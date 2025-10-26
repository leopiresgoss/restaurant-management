class CreateMenus < ActiveRecord::Migration[8.1]
  def change
    create_table :menus do |t|
      t.string :name

      t.timestamps
    end

    add_reference :menu_items, :menu, null: false, foreign_key: true
  end
end
