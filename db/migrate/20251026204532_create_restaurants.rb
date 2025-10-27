class CreateRestaurants < ActiveRecord::Migration[8.0]
  def change
    create_table :restaurants do |t|
      t.string :name, null: false
      t.timestamps
    end

    add_reference :menus, :restaurant, foreign_key: true
  end
end
