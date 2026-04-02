# spec/requests/authentication_spec.rb
require 'rails_helper'

RSpec.describe "API Key Authentication", type: :request do
  let(:valid_api_key) { ENV['API_KEY'] }
  let(:invalid_api_key) { "wrong_key" }

  it "allows access with valid API key" do
    get "/users", headers: { "X-API-KEY" => valid_api_key }
    expect(response).to have_http_status(:ok)
  end

  it "denies access with invalid API key" do
    get "/users", headers: { "X-API-KEY" => invalid_api_key }
    expect(response).to have_http_status(:unauthorized)
  end
end
