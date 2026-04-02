# spec/requests/newsletter_spec.rb
require 'rails_helper'

RSpec.describe "Newsletter Scheduling", type: :request do
  let(:api_key) { ENV['API_KEY'] }

  it "queues newsletter sending with valid data" do
    user = User.create!(email: "subscriber@example.com")
    newsletter = Newsletter.create!(subject: "Weekly Update", body: "Hello subscribers")

    expect {
      post "/newsletter/#{newsletter.id}/send", headers: { "X-API-KEY" => api_key }
    }.to change(Delayed::Job, :count).by(1)

    expect(response).to have_http_status(:accepted)
    expect(newsletter.reload.status).to eq("queued")
  end

  it "rejects newsletter creation without subject" do
    post "/newsletters", params: { body: "Hello subscribers" }, headers: { "X-API-KEY" => api_key }
    expect(response).to have_http_status(:unprocessable_entity)
    expect(JSON.parse(response.body)["errors"]).to include("Subject can't be blank")
  end

  it "rejects newsletter creation without body" do
    post "/newsletters", params: { subject: "Weekly Update" }, headers: { "X-API-KEY" => api_key }
    expect(response).to have_http_status(:unprocessable_entity)
    expect(JSON.parse(response.body)["errors"]).to include("Body can't be blank")
  end
end
