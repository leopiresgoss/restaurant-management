class Menu < ApplicationRecord
  belongs_to :restaurant, optional: true

  has_many :menu_menu_items, dependent: :destroy
  has_many :menu_items, through: :menu_menu_items

  accepts_nested_attributes_for :menu_items, allow_destroy: true

  validates :name, presence: true
  validates :restaurant, presence: true
end
