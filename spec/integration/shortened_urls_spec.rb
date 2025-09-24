require 'swagger_helper'

RSpec.describe 'ShortenedUrls API', type: :request do
  path '/api/shortened_urls' do
    post 'Creates a shortened URL' do
      consumes 'application/json'
      parameter name: :original_url, in: :body, schema: { type: :string }
      security [bearerAuth: []]
      response '200', 'shortened url created' do
        let(:original_url) { 'https://longexample.com' }
        run_test!
      end
    end
  end
end
