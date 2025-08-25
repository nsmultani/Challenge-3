require_relative 'ar'
require_relative 'models/product'

# Find products with stock > 40
Product.where("stock_quantity > 40").each do |product|
  product.stock_quantity += 1
  product.save
end
