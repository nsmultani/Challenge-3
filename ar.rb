# ar.rb
require 'active_record'
require 'sqlite3'
require 'faker'


ActiveRecord::Base.establish_connection(
  adapter: 'sqlite3',
  database: 'db/development.sqlite3'
)

ActiveRecord::Base.logger = Logger.new(STDOUT)
