# app/controllers/api/shortened_urls_controller.rb
class Api::ShortenedUrlsController < 
  before_action :authenticate

  def create
    url = ShortenedUrl.new(original_url: params[:original_url])
    if url.save
      render json: { short_url: short_url_url(url.short_code) }
    else
      render json: { errors: url.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private

  def authenticate
    render json: { error: "Unauthorized" }, status: :unauthorized unless request.headers["Authorization"] == "Bearer 12345APISECRET"
  end
end
