require_relative 'ar'
require_relative 'models/product'
require_relative 'models/category'

# Find any product
product = Product.first
puts product.inspect

# Total number of products
puts "Total Products: #{Product.count}"

# Products above $10 and name begins with 'C'
products_c = Product.where("price > 10 AND name LIKE 'C%'")
puts "Products > $10 and name starts with C:"
products_c.each { |p| puts p.name }

# Total products with low stock (< 5)
low_stock = Product.where("stock_quantity < 5").count
puts "Low stock products (<5): #{low_stock}"

# Category name associated with a product
puts "Category for '#{product.name}': #{product.category.name}"

# Find category and build a new product
category = Category.find_by(name: "Electronics")
category.products.create(name: "Smartwatch", description: "Wearable device", price: 99.99, stock_quantity: 10)

# Find category and fetch expensive products
expensive = category.products.where("price > 50")
puts "Expensive products in #{category.name}:"
expensive.each { |p| puts p.name }
