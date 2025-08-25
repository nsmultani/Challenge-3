# migrate.rb
require_relative 'ar'
Dir["migrations/*.rb"].each { |file| require_relative file }
