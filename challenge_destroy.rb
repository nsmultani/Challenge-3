require_relative 'ar'
require_relative 'models/product'

# Delete one product created before (e.g., "Mouse")
product = Product.find_by(name: "Mouse")
product.destroy if product
