FactoryBot.define do
  factory :user do
    first_name { "John" }
    last_name { "Doe" }
    sequence(:email) { |n| "user#{n}@example.com" }
    phone { "3001234567" }
    password { "password123" }
    password_confirmation { "password123" }
    status { "active" }
    residence
  end
end
