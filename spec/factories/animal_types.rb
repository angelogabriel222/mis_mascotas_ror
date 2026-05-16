FactoryBot.define do
  factory :animal_type do
    sequence(:name) { |n| "Animal Type #{n}" }
    icon { "🐾" }
  end
end
