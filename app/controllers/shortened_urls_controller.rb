# app/controllers/shortened_urls_controller.rb
class ShortenedUrlsController < ActionController::Base
  def new
    @shortened_url = ShortenedUrl.new
  end

  def create
    @shortened_url = ShortenedUrl.new(original_url: params[:original_url])
    if @shortened_url.save
      @success = true
      render :new
    else
      render :new
    end
  end

  def show
    @shortened_url = ShortenedUrl.find_by(short_code: params[:id])
    if @shortened_url
      redirect_to @shortened_url.original_url
    else
      render plain: "URL not found", status: :not_found
    end
  end
end
