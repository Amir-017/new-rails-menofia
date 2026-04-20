# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

# Clear old data
PostEditor.destroy_all
Post.destroy_all
User.destroy_all

# Users
user1 = User.create!(name: "Amir", email: "amir@test.com")
user2 = User.create!(name: "Ali", email: "ali@test.com")
user3 = User.create!(name: "Sara", email: "sara@test.com")

# Posts (creator)
post1 = Post.create!(title: "First Post", body: "Hello World", user_id: user1.id)
post2 = Post.create!(title: "Second Post", body: "Rails is awesome", user_id: user2.id)

# Editors (Many-to-Many)
PostEditor.create!(post: post1, user: user2)
PostEditor.create!(post: post1, user: user3)
PostEditor.create!(post: post2, user: user1)

puts "Seed data created successfully!"