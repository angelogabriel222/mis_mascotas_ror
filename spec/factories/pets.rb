FactoryBot.define do
  factory :pet do
    name { "Buddy" }
    birth_date { 2.years.ago }
    weight { 10.5 }
    color { "brown" }
    description { "A lovely pet" }
    status { "active" }
    user
    animal_type
    breed
  end
end
