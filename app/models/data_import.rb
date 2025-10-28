class DataImport < ApplicationRecord
  has_many :menu_items
  has_one_attached :file

  validates :file, presence: true

  validate :correct_document_type

  private

  def correct_document_type
    if file.attached? && !file.content_type.in?(%w[application/json])
      errors.add(:file, "must be a JSON file")
    end
  end
end
