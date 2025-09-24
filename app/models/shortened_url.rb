class ShortenedUrl < ApplicationRecord

	validates :original_url, presence: true

	before_create :generate_short_code

	private
	
	def generate_short_code
		self.short_code = SecureRandom.urlsafe_base64(6)
	end
	
end
