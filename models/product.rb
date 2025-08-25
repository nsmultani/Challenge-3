require 'active_record'
require_relative 'category'

class Product < ActiveRecord::Base
  belongs_to :category

  # Validations
  validates :name, presence: true, uniqueness: true, length: { minimum: 4 }
  validates :description, :price, :stock_quantity, presence: true

  # Columns in products table:
  # id, name, description, price, stock_quantity, category_id, created_at, updated_at
end
