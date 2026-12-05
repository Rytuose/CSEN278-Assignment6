# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
Cartprod.delete_all
Cart.delete_all
Order.delete_all
Review.delete_all
Product.delete_all
User.delete_all

image1 = File.binread(Rails.root.join("app/assets/images/p1.png"))
image2 = File.binread(Rails.root.join("app/assets/images/p2.png"))
image3 = File.binread(Rails.root.join("app/assets/images/p3.png"))
image4 = File.binread(Rails.root.join("app/assets/images/p4.png"))

# Create Products
product1 = Product.create!(name: 'Anchor', 
    description:
      %{
        A heavy object that keeps ships from drifting.
      },
    image_data: image1,
    image_type: 'image/png',
    price: 50.00)

product2 = Product.create!(name: 'Apple', 
    description:
      %{
        A fresh green apple.
      },
    image_data: image2,
    image_type: 'image/png',
    price: 1.99)

product3 = Product.create!(name: 'Bananas', 
    description:
      %{
        A batch of 4 bananas.
      },
    image_data: image3,
    image_type: 'image/png',
    price: 1.99)

product4 = Product.create!(name: 'Barrel', 
  description:
    %{
      A barrel that can be used to store liquids.
    },
  image_data: image4,
  image_type: 'image/png',
  price: 14.99)


# Create Users  
user1 = User.create!(username: 'User1',
  password: 'Password',
  admin: false)

user2 = User.create!(username: 'User2',
  password: 'Password',
  admin: false)

admin = User.create!(username: 'Admin',
  password: 'Password',
  admin: true)


# Create Reviews
Review.create!(rating: 5,
  comment: "Great!",
  user_id: user1.id,
  product_id: product1.id)

Review.create!(rating: 5,
  comment: "Amazing!",
  user_id: user2.id,
  product_id: product1.id)

Review.create!(rating: 1,
  comment: "Awful...",
  user_id: user2.id,
  product_id: product2.id)


# Create an order for User 1
order = Order.create!(name: "User1 (Seeded Order)",
  address: "SCU",
  email: "user1@scu.edu",
  paytype: "Venmo",
  user_id: user1.id)

Cartprod.create!(product_id: product1.id,
  quantity: 2,
  order_id: order.id)

Cartprod.create!(product_id: product2.id,
  quantity: 1,
  order_id: order.id)