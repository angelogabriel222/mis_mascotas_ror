FactoryBot.define do
  factory :pet_vaccine do
    administered_date { 1.month.ago }
    next_dose_date { 1.month.from_now }
    veterinarian_name { "Dr. Smith" }
    notes { "No issues" }
    status { "pending" }
    pet
    vaccine
  end
end
