# spec/requests/users_spec.rb
require 'rails_helper'

RSpec.describe "User Management", type: :request do
  let(:api_key) { ENV['API_KEY'] }

  it "registers a new user with valid email" do
    post "/users", params: { email: "new@example.com" }, headers: { "X-API-KEY" => api_key }
    expect(response).to have_http_status(:created)
    expect(JSON.parse(response.body)["email"]).to eq("new@example.com")
  end

  it "rejects invalid email format" do
    post "/users", params: { email: "not-an-email" }, headers: { "X-API-KEY" => api_key }
    expect(response).to have_http_status(:unprocessable_entity)
    expect(JSON.parse(response.body)["errors"]).to include("Email is invalid")
  end

  it "rejects duplicate email" do
    User.create!(email: "test@example.com")
    post "/users", params: { email: "test@example.com" }, headers: { "X-API-KEY" => api_key }
    expect(response).to have_http_status(:unprocessable_entity)
    expect(JSON.parse(response.body)["errors"]).to include("Email has already been taken")
  end

  it "unsubscribes a user" do
    user = User.create!(email: "test@example.com")
    delete "/users/#{user.id}", headers: { "X-API-KEY" => api_key }
    expect(response).to have_http_status(:ok)
    expect(User.exists?(user.id)).to be_falsey
  end
end
