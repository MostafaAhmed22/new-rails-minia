# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
PostEditor.destroy_all
Post.destroy_all
User.destroy_all

# 1. Create Users who will act as Creators
user = User.find_or_create_by!(email: "mostafa@gmail.com") do |u|
  u.name = "Mostafa Ahmed"
  u.DOB = Date.parse("2002-12-23")
  u.phone_number = "01112345678"
end

# 2. Create Users who will act as Editors
editor= User.find_or_create_by!(email: "nabil@gmail.com") do |u|
  u.name = "Nabil Abdel-Azim"
  u.DOB = Date.parse("1999-11-01")
  u.phone_number = "01012345678"
end

# Use the custom 'creator' association we defined in the User model
post = user.creator.create!(
  title: "Mastering Rails Migrations",
  content: "Database migrations are a powerful tool for managing schema evolution safely..."
)

post2 = user.creator.create!(
  title: "Understanding MVC Architecture",
  content: "Routes hand off requests to controllers, which manipulate models and render views."
)


# Assign editors to post1
post.editors << editor
post.editors << editor

# Assign editor to post2
post2.editors << editor

# Assign editor to post3
post3.editors << editor
