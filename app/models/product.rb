class Product < ApplicationRecord
  has_many :subscribers, dependent: :destroy
  validates :inventory_count, numericality: { greater_than_or_equal_to: 0 }
end
