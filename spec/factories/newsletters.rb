FactoryBot.define do
  factory :newsletter do
    subject { "Weekly Update" }
    body    { "Hello subscribers" }
    status  { "pending" }

    # Trait for missing subject
    trait :missing_subject do
      subject { nil }
    end

    # Trait for missing body
    trait :missing_body do
      body { nil }
    end

    # Trait for queued status
    trait :queued do
      status { "queued" }
    end

    # Trait for sent status
    trait :sent do
      status { "sent" }
    end
  end
end
