json.array! @menus do |menu|
  json.extract! menu, :id, :restaurant_id, :name, :created_at, :updated_at
  json.menu_items menu.menu_items do |menu_item|
    json.extract! menu_item, :id, :name, :price
  end
end
