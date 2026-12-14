restaurants = [
  { name: "Prairie Smoke BBQ", cuisine: "Barbecue", description: "Slow smoked brisket and ribs." },
  { name: "The Copper Kettle", cuisine: "Diner", description: "All day breakfast and big portions." },
  { name: "Lucky Basil", cuisine: "Thai", description: "Curries, noodles, and spicy stir fry." },
  { name: "North Fork Pizza Co.", cuisine: "Pizza", description: "Wood fired pizza with local toppings." },
  { name: "Iron Mesa Cantina", cuisine: "Mexican", description: "Street tacos and fresh salsa." }
]

restaurants.each do |r|
  Restaurant.find_or_create_by!(name: r[:name]) do |restaurant|
    restaurant.cuisine = r[:cuisine]
    restaurant.description = r[:description]
  end
end

User.find_or_create_by!(email_address: "demo@example.com") do |user|
  user.password = "password"
end