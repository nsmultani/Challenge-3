# migrations/001_create_schema.rb
require_relative '../ar'

ActiveRecord::Schema.define do
  create_table :categories, force: true do |t|
    t.string :name
    t.timestamps
  end

  create_table :products, force: true do |t|
    t.string :name
    t.text :description
    t.decimal :price, precision: 8, scale: 2
    t.integer :stock_quantity
    t.references :category, foreign_key: true
    t.timestamps
  end
end
