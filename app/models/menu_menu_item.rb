class MenuMenuItem < ApplicationRecord
  belongs_to :menu
  belongs_to :menu_item

  validate :menu_items_must_belong_to_same_restaurant

  private

  def menu_items_must_belong_to_same_restaurant
    return unless menu_item.present? && menu.present?

    existing_restaurants = menu_item.menus.map(&:restaurant_id).uniq

    if existing_restaurants.any? && !existing_restaurants.include?(menu.restaurant_id)
      errors.add(:base, "Menu item can only be added to menus from the same restaurant")
    end
  end
end
