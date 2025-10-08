# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end


require 'faker'

Product.destroy_all

# 676 = 26 x 26，sure exactly 676 products, a simple double loop
26.times do
  26.times do
    Product.create!(
      title: Faker::Commerce.product_name,
      description: Faker::Lorem.paragraph(sentence_count: 2),
      price: Faker::Commerce.price(range: 1.0..999.99),
      stock_quantity: Faker::Number.between(from: 0, to: 500)
    )
  end
end

puts "Seeded #{Product.count} products."