class AddUniqueIndexToMenuItemName < ActiveRecord::Migration[8.1]
  def change
    # Handle existing duplicates before adding unique index
    reversible do |dir|
      dir.up do
        duplicate_names = MenuItem.group(:name).having("count(*) > 1").pluck(:name)

        duplicate_names.each do |name|
          items = MenuItem.where(name: name).order(:created_at)

          items.offset(1).each do |item|
            # Append created_at timestamp to make it unique
            timestamp = item.created_at.strftime("%Y%m%d%H%M%S")
            item.update_column(:name, "#{name}_#{timestamp}")
          end
        end
      end
    end

    add_index :menu_items, :name, unique: true
  end
end
