FactoryBot.define do
  factory :admin do
    first_name { "Admin" }
    last_name { "User" }
    sequence(:email) { |n| "admin#{n}@example.com" }
    password { "password123" }
    password_confirmation { "password123" }
    super_admin { false }
    status { "active" }
  end
end
