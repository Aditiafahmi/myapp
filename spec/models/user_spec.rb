require 'rails_helper'

RSpec.describe User, type: :model do
  subject { described_class.new(email: "valid@example.com") }

  describe "validations" do
    it "is valid with a proper email" do
      expect(subject).to be_valid
    end

    it "is invalid without an email" do
      subject.email = nil
      expect(subject).not_to be_valid
      expect(subject.errors[:email]).to include("can't be blank")
    end

    it "is invalid with an improperly formatted email" do
      subject.email = "not-an-email"
      expect(subject).not_to be_valid
      expect(subject.errors[:email]).to include("is invalid")
    end

    it "is invalid with a duplicate email" do
      described_class.create!(email: "duplicate@example.com")
      duplicate_user = described_class.new(email: "duplicate@example.com")
      expect(duplicate_user).not_to be_valid
      expect(duplicate_user.errors[:email]).to include("has already been taken")
    end
  end
end
