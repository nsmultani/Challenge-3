require 'active_record'
require_relative 'product'

class Category < ActiveRecord::Base
  has_many :products
end
