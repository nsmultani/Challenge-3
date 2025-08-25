require_relative 'ar'
require_relative 'models/product'

# Way 1: new + save
p1 = Product.new(name: "Lamp", description: "LED Table Lamp", price: 20, stock_quantity: 10)
p1.save

# Way 2: create
p2 = Product.create(name: "Speaker", description: "Bluetooth speaker", price: 50, stock_quantity: 25)

# Way 3: using block
p3 = Product.new
p3.name = "Mouse"
p3.description = "Wireless Mouse"
p3.price = 15
p3.stock_quantity = 50
p3.save

# Invalid product (missing name)
bad = Product.new(description: "Broken item", price: 1, stock_quantity: 2)
unless bad.save
  puts "Errors:"
  puts bad.errors.full_messages
end
