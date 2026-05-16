FactoryBot.define do
  factory :vaccine do
    sequence(:name) { |n| "Vaccine #{n}" }
    description { "Important vaccine" }
    recommended_age_months { 2 }
    animal_type
  end
end
