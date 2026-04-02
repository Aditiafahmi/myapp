FactoryBot.define do
  factory :user do
    # Default valid email
    sequence(:email) { |n| "user#{n}@example.com" }

    # Trait for invalid email format
    trait :invalid_email do
      email { "not-an-email" }
    end

    # Trait for duplicate email (use after creating a user with same email)
    trait :duplicate_email do
      email { "duplicate@example.com" }
    end

    # Trait for missing email
    trait :missing_email do
      email { nil }
    end
  end
end
