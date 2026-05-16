FactoryBot.define do
  factory :residence do
    sequence(:name) { |n| "Residence #{n}" }
    description { "A nice place" }
  end
end
