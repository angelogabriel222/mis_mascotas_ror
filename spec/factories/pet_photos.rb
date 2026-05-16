FactoryBot.define do
  factory :pet_photo do
    caption { "Cute photo" }
    is_primary { false }
    pet
  end
end
