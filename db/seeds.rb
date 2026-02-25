
puts "Cleaning database..."
Flat.destroy_all

puts "Creating flats..."
20.times do
 Flat.create!(
    name: Faker::Name.name,
    address: Faker::Address.full_address,
    description: Faker::Lorem.paragraph,
    price_per_night: Faker::Number.decimal(l_digits: 2),
    number_of_guests: Faker::Number.decimal_part(digits: 2)
  )
end
puts "Finished! Created #{Flat.count} flats."
