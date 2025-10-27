json.array! @restaurants do |restaurant|
  json.extract! restaurant, :id, :name
  json.menus do
    json.partial! "menus/menu", collection: restaurant.menus, as: :menu
  end
end
