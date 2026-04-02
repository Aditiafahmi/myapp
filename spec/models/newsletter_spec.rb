require 'rails_helper'

RSpec.describe Newsletter, type: :model do
  subject { described_class.new(subject: "Weekly Update", body: "Hello subscribers") }

  describe "validations" do
    it "is valid with subject and body" do
      expect(subject).to be_valid
    end

    it "is invalid without a subject" do
      subject.subject = nil
      expect(subject).not_to be_valid
      expect(subject.errors[:subject]).to include("can't be blank")
    end

    it "is invalid without a body" do
      subject.body = nil
      expect(subject).not_to be_valid
      expect(subject.errors[:body]).to include("can't be blank")
    end
  end

  describe "status enum" do
    it "defaults to pending" do
      newsletter = described_class.create!(subject: "Test", body: "Body")
      expect(newsletter.status).to eq("pending")
    end

    it "can be set to queued" do
      subject.status = "queued"
      expect(subject.status).to eq("queued")
    end

    it "can be set to sent" do
      subject.status = "sent"
      expect(subject.status).to eq("sent")
    end
  end
end
