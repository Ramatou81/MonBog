# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
# db/seeds.rb

# Suppression des données existantes pour éviter doublons
Like.delete_all
Comment.delete_all
Article.delete_all
User.delete_all
Account.delete_all

# Création d'un compte
account = Account.create!(name: "Compte Test")

# Création des utilisateurs liés à ce compte
users = [
  { email: "admin@example.com", password: "123456", role: :admin },
  { email: "redacteur@example.com", password: "123456", role: :redacteur },
  { email: "lecteur@example.com", password: "123456", role: :lecteur }
]

users.each do |u|
  User.create!(
    email: u[:email],
    password: u[:password],
    password_confirmation: u[:password],
    role: u[:role],
    account: account
  )
end

# Création d'articles pour le compte (par exemple par l'admin)
admin = User.find_by(email: "admin@example.com")

3.times do |i|
  Article.create!(
    title: "Article #{i + 1}",
    content: "Contenu de l'article #{i + 1}",
    account: account,
    user: admin,
    secure_id: SecureRandom.hex(8)
  )
end

puts "Seed terminé : 1 compte, #{users.size} utilisateurs, 3 articles créés."
