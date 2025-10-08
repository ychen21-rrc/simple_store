# db/seeds.rb
require "csv"

Product.destroy_all
Category.destroy_all

csv_path = Rails.root.join("db/products.csv")
csv_text = File.read(csv_path)

rows = CSV.parse(csv_text, headers: true)

rows.each_with_index do |row, idx|
  # Normalize headers: strip whitespace, downcase, and replace spaces with underscores
  h = row.to_h.transform_keys { |k| k.to_s.strip.downcase.gsub(/\s+/, "_") }

  # sure compatibility with both name/title and stock_quantity/stock_quantity (with space)
  title        = (h["title"] || h["name"]).to_s.strip
  description  = h["description"].to_s.strip
  price        = h["price"].to_s.strip
  stock_qty    = (h["stock_quantity"] || h["stock_quantity"]).to_s.strip
  stock_qty    = (stock_qty.empty? ? nil : stock_qty).to_i
  category_name= h["category"].to_s.strip

  if title.empty?
    warn "[WARN] Row #{idx+1}: title/name is empty, skipped. Content: #{row.inspect}"
    next
  end

  category = Category.find_or_create_by!(name: category_name.presence || "Uncategorized")

  Product.create!(
    title: title,
    description: description.presence || "N/A",
    price: price.to_f,
    stock_quantity: stock_qty || 0,
    category: category
  )
end

puts "Categories: #{Category.count}, Products: #{Product.count}"
