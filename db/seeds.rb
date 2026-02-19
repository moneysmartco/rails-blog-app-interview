# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).

# Clear existing data
Article.destroy_all
Author.destroy_all
User.destroy_all

# Create Authors
author1 = Author.create!(
  name: "Jane Smith",
  email: "jane@example.com",
  bio: "Tech enthusiast and software engineer with 10 years of experience in web development."
)

author2 = Author.create!(
  name: "John Doe",
  email: "john@example.com",
  bio: "Full-stack developer passionate about Ruby on Rails and modern web technologies."
)

author3 = Author.create!(
  name: "Alice Johnson",
  email: "alice@example.com",
  bio: "Content writer and developer advocate focused on making technology accessible."
)

# Create Users
User.create!([
  { username: "techfan", email: "techfan@example.com" },
  { username: "codelover", email: "codelover@example.com" },
  { username: "railsdev", email: "railsdev@example.com" },
  { username: "webmaster", email: "webmaster@example.com" }
])

# Create Articles
Article.create!([
  {
    title: "Getting Started with Ruby on Rails",
    content: "Ruby on Rails is a powerful web application framework that makes it easy to build modern web applications. In this article, we'll explore the basics of Rails and how to get started with your first project.",
    published_at: 5.days.ago,
    author: author1
  },
  {
    title: "Understanding MVC Architecture",
    content: "The Model-View-Controller (MVC) pattern is fundamental to Rails development. This pattern separates your application into three interconnected components, making it easier to manage and scale your code.",
    published_at: 3.days.ago,
    author: author1
  },
  {
    title: "Building RESTful APIs with Rails",
    content: "REST APIs are the backbone of modern web applications. Learn how to build robust, scalable APIs using Ruby on Rails with proper routing, controllers, and serialization.",
    published_at: 2.days.ago,
    author: author2
  },
  {
    title: "Database Design Best Practices",
    content: "A well-designed database is crucial for application performance. Discover best practices for database schema design, indexing, and optimization in Rails applications.",
    published_at: 1.day.ago,
    author: author2
  },
  {
    title: "Introduction to Active Record",
    content: "Active Record is Rails' ORM that simplifies database interactions. This guide covers associations, validations, callbacks, and query optimization.",
    published_at: Time.current,
    author: author3
  }
])

puts "Seed data created successfully!"
puts "Authors: #{Author.count}"
puts "Users: #{User.count}"
puts "Articles: #{Article.count}"
