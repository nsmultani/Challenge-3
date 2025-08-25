require_relative 'ar'
require_relative 'models/category'

puts "All Categories in the Database:"
Category.all.each do |category|
  puts "- #{category.name}"
end
