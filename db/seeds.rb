require "faker"

puts "Destroying database..."
Like.destroy_all
Comment.destroy_all
PrivateMessage.destroy_all
Gossip.destroy_all
Tag.destroy_all
User.destroy_all
City.destroy_all

puts "Creating cities..."
10.times do
  City.create!(
    name: Faker::Address.city,
    zip_code: Faker::Address.zip_code
  )
end

puts "Creating users..."
10.times do
  User.create!(
    first_name: Faker::Name.first_name,
    last_name: Faker::Name.last_name,
    description: Faker::Lorem.sentence,
    email: Faker::Internet.email,
    age: rand(18..80),
    city: City.all.sample
  )
end

puts "Creating gossips..."
20.times do
  Gossip.create!(
    title: Faker::Lorem.words(number: 3).join(" "),
    content: Faker::Lorem.paragraph,
    user: User.all.sample
  )
end

puts "Creating tags..."
10.times do
  Tag.create!(
    title: Faker::Lorem.word
  )
end

puts "Linking gossips and tags..."
Gossip.all.each do |gossip|
  gossip.tags << Tag.all.sample(rand(1..3))
end

puts "Creating private messages..."
users = User.all

10.times do
  sender = users.sample
  pm = PrivateMessage.create!(
    content: Faker::Lorem.paragraph,
    sender: sender
  )

  receivers = (users - [sender]).sample(rand(1..3))
  receivers.each do |receiver|
    PrivateMessageUser.create!(
      private_message: pm,
      user: receiver
    )
  end
end


puts "Creating comments..."
20.times do
  Comment.create!(
    content: Faker::Lorem.sentence,
    user: User.all.sample,
    gossip: Gossip.all.sample
  )
end

puts "Creating likes..."
20.times do
  likeable = [Gossip.all.sample, Comment.all.sample].sample

  Like.create!(
    user: User.all.sample,
    likeable: likeable
  )
end

puts "Seeding done!"
