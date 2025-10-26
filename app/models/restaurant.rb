class Restaurant < ApplicationRecord
  has_many :menus
  accepts_nested_attributes_for :menus, allow_destroy: true

  validates :name, presence: true
end
