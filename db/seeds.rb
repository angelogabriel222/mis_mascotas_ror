# Create residences
residences = %w[Casa Apartamento Conjunto Residencial Finca Otro].map do |name|
  Residence.find_or_create_by!(name: name)
end

# Create admins
Admin.find_or_create_by!(email: 'super_admin@mismascotas.com') do |admin|
  admin.first_name = 'Super'
  admin.last_name = 'Admin'
  admin.password = 'password123'
  admin.password_confirmation = 'password123'
  admin.super_admin = true
end

Admin.find_or_create_by!(email: 'admin@mismascotas.com') do |admin|
  admin.first_name = 'Admin'
  admin.last_name = 'Regular'
  admin.password = 'password123'
  admin.password_confirmation = 'password123'
  admin.super_admin = false
end

# Create animal types
animal_types_data = [
  { name: 'Perro', icon: '🐕' },
  { name: 'Gato', icon: '🐈' },
  { name: 'Conejo', icon: '🐇' },
  { name: 'Ave', icon: '🐦' },
  { name: 'Reptil', icon: '🦎' },
  { name: 'Hamster', icon: '🐹' },
  { name: 'Pez', icon: '🐠' },
  { name: 'Otro', icon: '🐾' }
]

animal_types = animal_types_data.map do |data|
  AnimalType.find_or_create_by!(name: data[:name]) do |at|
    at.icon = data[:icon]
  end
end

# Create breeds
breeds_data = {
  'Perro' => [ 'Labrador', 'Pastor Alemán', 'Bulldog Francés', 'Golden Retriever' ],
  'Gato' => [ 'Siamés', 'Persa', 'Maine Coon', 'Bengalí' ],
  'Conejo' => [ 'Enano Holandés', 'Cabeza de León', 'Rex', 'Belier' ],
  'Ave' => [ 'Canario', 'Periquito', 'Cacatúa', 'Agaporni' ],
  'Reptil' => [ 'Iguana', 'Gecko Leopardo', 'Tortuga', 'Pitón' ],
  'Hamster' => [ 'Sirio', 'Ruso', 'Roborowski', 'Chino' ],
  'Pez' => [ 'Goldfish', 'Betta', 'Guppy', 'Tetra' ],
  'Otro' => [ 'Hurón', 'Erizo', 'Chinchilla', 'Ardilla' ]
}

breeds_data.each do |type_name, breed_names|
  animal_type = AnimalType.find_by!(name: type_name)
  breed_names.each do |breed_name|
    Breed.find_or_create_by!(name: breed_name, animal_type: animal_type)
  end
end

# Create vaccines
vaccines_data = {
  'Perro' => [
    { name: 'Parvovirus', recommended_age_months: 2 },
    { name: 'Moquillo', recommended_age_months: 2 },
    { name: 'Rabia', recommended_age_months: 4 }
  ],
  'Gato' => [
    { name: 'Panleucopenia', recommended_age_months: 2 },
    { name: 'Rinotraqueítis', recommended_age_months: 2 },
    { name: 'Rabia', recommended_age_months: 4 }
  ],
  'Conejo' => [
    { name: 'Mixomatosis', recommended_age_months: 2 },
    { name: 'Enfermedad Hemorrágica', recommended_age_months: 2 }
  ],
  'Ave' => [
    { name: 'Vacuna Newcastle', recommended_age_months: 1 },
    { name: 'Vacuna Gumboro', recommended_age_months: 1 }
  ]
}

vaccines_data.each do |type_name, vaccines|
  animal_type = AnimalType.find_by!(name: type_name)
  vaccines.each do |vaccine_data|
    Vaccine.find_or_create_by!(name: vaccine_data[:name], animal_type: animal_type) do |v|
      v.recommended_age_months = vaccine_data[:recommended_age_months]
    end
  end
end

# Create users
first_names = %w[Ana Carlos María Pedro Luisa Juan Sofia Diego Laura Miguel]
last_names = %w[García López Martínez Rodríguez Hernández Pérez Sánchez Ramírez Torres Flores]

10.times do |i|
  User.find_or_create_by!(email: "usuario#{i+1}@example.com") do |user|
    user.first_name = first_names[i]
    user.last_name = last_names[i]
    user.phone = "300#{1000000 + i}"
    user.password = 'password123'
    user.password_confirmation = 'password123'
    user.residence = residences.sample
  end
end

# Create pets with photos and vaccines
pet_names = %w[Max Luna Rocky Bella Toby Molly Simba Daisy Charlie Lucy]
colors = %w[Negro Blanco Marrón Gris Dorado Beige Naranja Atigrado]

User.all.each_with_index do |user, ui|
  rand(1..3).times do |pi|
    animal_type = AnimalType.all.sample
    breed = animal_type.breeds.sample
    pet_index = ui * 3 + pi

    pet = Pet.create!(
      user: user,
      animal_type: animal_type,
      breed: breed,
      name: pet_names[pet_index % pet_names.length],
      birth_date: rand(1..10).years.ago + rand(0..365).days,
      weight: rand(1.0..40.0).round(2),
      color: colors.sample,
      description: "Mascota muy cariñosa y juguetona.",
      status: 'active'
    )

    # Create pet vaccines
    animal_type.vaccines.sample(2).each do |vaccine|
      PetVaccine.create!(
        pet: pet,
        vaccine: vaccine,
        administered_date: rand(1..365).days.ago,
        next_dose_date: rand(1..365).days.from_now,
        veterinarian_name: "Dr. #{last_names.sample}",
        notes: "Aplicación sin complicaciones.",
        status: %w[pending administered].sample
      )
    end

    # Create pet photos
    rand(1..3).times do |j|
      PetPhoto.create!(
        pet: pet,
        caption: "Foto #{j + 1} de #{pet.name}",
        is_primary: j == 0
      )
    end
  end
end

puts "Seeds completados exitosamente!"
puts "Admins: #{Admin.count}"
puts "Users: #{User.count}"
puts "Pets: #{Pet.count}"
puts "Vaccines: #{Vaccine.count}"
