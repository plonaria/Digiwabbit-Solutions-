require 'rails_helper'

RSpec.describe "ShortenedUrls API", type: :request do
  it "creates a short URL with valid token" do
    post '/api/shortened_urls', params: { original_url: "https://longexample.com" }, headers: { "Authorization": "Bearer 12345APISECRET" }
    expect(response).to have_http_status(:ok)
    expect(JSON.parse(response.body)).to include("short_url")
  end

  it "fails without token" do
    post '/api/shortened_urls', params: { original_url: "https://longexample.com" }
    expect(response).to have_http_status(:unauthorized)
  end
end
