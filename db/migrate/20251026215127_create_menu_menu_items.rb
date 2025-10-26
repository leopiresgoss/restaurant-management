class CreateMenuMenuItems < ActiveRecord::Migration[8.1]
  def change
    create_table :menu_menu_items do |t|
      t.references :menu, null: false, foreign_key: true
      t.references :menu_item, null: false, foreign_key: true

      t.timestamps
    end

    # unique index to prevent duplicate associations
    add_index :menu_menu_items, [ :menu_id, :menu_item_id ], unique: true

    # Migrate existing data before removing the old foreign key
    reversible do |dir|
      dir.up do
        # Copy existing associations to the join table
        MenuItem.where.not(menu_id: nil).find_each do |menu_item|
          execute <<-SQL
            INSERT INTO menu_menu_items (menu_id, menu_item_id, created_at, updated_at)
            VALUES (#{menu_item.menu_id}, #{menu_item.id}, NOW(), NOW())
          SQL
        end
      end
    end

    # Remove the old foreign key and column
    remove_foreign_key :menu_items, :menus
    remove_reference :menu_items, :menu, index: true
  end
end
