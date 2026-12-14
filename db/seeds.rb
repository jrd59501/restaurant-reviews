# Restaurants
restaurants = [
  {
    name: "Prairie Smoke BBQ",
    cuisine: "Barbecue",
    image: "bbq.jpg",
    description: "Brisket smoked low and slow for 14 hours over post oak, plus ribs, pulled pork, and burnt ends when they have them. Sides are made from scratch and the cornbread comes out warm."
  },
  {
    name: "The Copper Kettle",
    cuisine: "Diner",
    image: "diner.jpg",
    description: "A classic counter-and-booth diner serving breakfast all day. Known for buttermilk pancakes the size of the plate, bottomless coffee, and a hash that sells out most Sundays."
  },
  {
    name: "Lucky Basil",
    cuisine: "Thai",
    image: "thai.jpg",
    description: "Family-run Thai kitchen with curries built from house-made paste. The pad thai is a safe bet, but the khao soi and drunken noodles are why regulars keep coming back. Ask for it Thai hot if you're brave."
  },
  {
    name: "North Fork Pizza Co.",
    cuisine: "Pizza",
    image: "pizza.jpg",
    description: "Neapolitan-style pies baked in a wood fired oven at 900 degrees, ready in about 90 seconds. Dough rests for two days, and the toppings change with whatever local farms have that week."
  },
  {
    name: "Iron Mesa Cantina",
    cuisine: "Mexican",
    image: "mexican.jpg",
    description: "Street tacos on fresh corn tortillas pressed to order, with a salsa bar that runs from mild to dangerous. The al pastor is carved right off the trompo."
  },
  {
    name: "Stack & Smash",
    cuisine: "Burgers",
    image: "burger.jpg",
    description: "Smash burgers with crispy lace edges, American cheese, and a toasted potato bun. Fries are hand cut and double fried. The double with grilled onions is the one to get."
  },
  {
    name: "Noodle Lantern",
    cuisine: "Ramen",
    image: "ramen.jpg",
    description: "A tiny ramen counter with tonkotsu broth simmered for 18 hours. Noodles are made in house every morning, and the soft eggs are marinated overnight in soy and mirin."
  },
  {
    name: "Tide & Rice",
    cuisine: "Sushi",
    image: "sushi.jpg",
    description: "Quiet sushi bar with fish flown in twice a week. Sit at the counter for the chef's omakase, or keep it simple with hand rolls and a bowl of miso."
  },
  {
    name: "Saffron House",
    cuisine: "Indian",
    image: "indian.jpg",
    description: "North Indian cooking with a clay tandoor in the back. Creamy malai chicken, slow cooked dal, and garlic naan that comes out blistered and hot."
  },
  {
    name: "Morning Proof Bakery",
    cuisine: "Bakery & Cafe",
    image: "bakery.jpg",
    description: "Neighborhood bakery that opens at 6 with croissants, sourdough, and cinnamon rolls fresh from the oven. Good coffee, a few tables, and a line out the door on Saturdays."
  }
]

restaurants.each do |r|
  restaurant = Restaurant.find_or_initialize_by(name: r[:name])
  restaurant.update!(cuisine: r[:cuisine], description: r[:description], image: r[:image])
end

# Demo login for testing
if Rails.env.development?
  User.find_or_create_by!(email_address: "demo@example.com") do |user|
    user.password = "password"
  end
end

# Sample reviewers
reviewers = {}
["maria", "dave", "kenji", "tasha", "luis", "brooke"].each do |name|
  reviewers[name] = User.find_or_create_by!(email_address: "#{name}@example.com") do |user|
    user.password = Rails.env.development? ? "password123" : SecureRandom.hex(16)
  end
end

# Sample reviews
reviews = [
  ["Prairie Smoke BBQ", "dave", 5, "Best brisket I've had outside of Texas. Bark was perfect and it pulled apart with a fork. Get there before noon or the burnt ends are gone."],
  ["Prairie Smoke BBQ", "tasha", 4, "Ribs were fall off the bone good. Mac and cheese was a little dry but the cornbread made up for it."],
  ["Prairie Smoke BBQ", "luis", 5, "Smelled it from the parking lot. Pulled pork sandwich with the vinegar sauce is the move."],
  ["The Copper Kettle", "maria", 5, "Pancakes were huge and fluffy, coffee never ran out. Exactly what a diner should be."],
  ["The Copper Kettle", "brooke", 4, "Great Sunday breakfast spot. Wait was about 20 minutes but the corned beef hash was worth it."],
  ["The Copper Kettle", "dave", 3, "Food was solid but it gets loud and packed on weekends. Weekday mornings are better."],
  ["Lucky Basil", "kenji", 5, "The khao soi is the real deal. Rich coconut broth, crispy noodles on top. Already planning my next visit."],
  ["Lucky Basil", "maria", 4, "Ordered medium spicy and it was plenty. Green curry was fresh and the portions were big."],
  ["Lucky Basil", "brooke", 5, "Owners are super friendly and the drunken noodles are addictive. Best Thai around here."],
  ["North Fork Pizza Co.", "tasha", 5, "Crust is light and charred in all the right spots. The seasonal mushroom pie was incredible."],
  ["North Fork Pizza Co.", "luis", 4, "Really good margherita. Pies are on the smaller side so plan on one per person."],
  ["Iron Mesa Cantina", "kenji", 4, "Al pastor tacos were great and the tortillas are clearly fresh. Salsa bar is a nice touch."],
  ["Iron Mesa Cantina", "dave", 5, "Tried the hottest salsa on the bar. Regret nothing. Carnitas were perfect."],
  ["Iron Mesa Cantina", "maria", 4, "Quick, cheap, and really good. The horchata is a must."],
  ["Stack & Smash", "luis", 5, "Those crispy edges are everything. Double with onions and a side of fries, no notes."],
  ["Stack & Smash", "brooke", 4, "Really good burger for the price. Fries could use more salt but I'd still go back."],
  ["Stack & Smash", "dave", 4, "Simple menu done right. Grab extra napkins."],
  ["Noodle Lantern", "kenji", 5, "Broth is thick and rich, noodles have a great chew. Felt like I was back in Tokyo."],
  ["Noodle Lantern", "tasha", 4, "Only like 10 seats so expect a wait. The spicy miso ramen was worth it."],
  ["Tide & Rice", "maria", 5, "Did the omakase at the counter and it was the best meal I've had all year. Chef explained every piece."],
  ["Tide & Rice", "kenji", 4, "Fish is super fresh. A little pricey but you get what you pay for."],
  ["Saffron House", "luis", 5, "The malai chicken is creamy and mild, perfect with the garlic naan. Huge portions too."],
  ["Saffron House", "brooke", 4, "Dal was amazing and the staff helped us pick dishes. Spice levels are no joke."],
  ["Saffron House", "tasha", 5, "Best Indian food in the area. Get the naan basket for the table."],
  ["Morning Proof Bakery", "maria", 5, "The croissants shatter when you bite them. Get there early, they sell out by 9."],
  ["Morning Proof Bakery", "dave", 4, "Cinnamon roll was huge and still warm. Coffee was good, seating is tight."]
]

reviews.each do |restaurant_name, reviewer, rating, body|
  restaurant = Restaurant.find_by!(name: restaurant_name)
  review = Review.find_or_initialize_by(restaurant: restaurant, user: reviewers[reviewer])
  review.update!(rating: rating, body: body)
end

puts "Seeded #{Restaurant.count} restaurants, #{User.count} users, #{Review.count} reviews"
