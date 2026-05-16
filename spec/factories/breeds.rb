FactoryBot.define do
  factory :breed do
    sequence(:name) { |n| "Breed #{n}" }
    description { "A wonderful breed" }
    animal_type
  end
end
