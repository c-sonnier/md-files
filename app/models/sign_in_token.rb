class SignInToken < ApplicationRecord
  TOKEN_EXPIRY = 15.minutes

  validates :email, presence: true, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :token, presence: true, uniqueness: true
  validates :expires_at, presence: true

  normalizes :email, with: ->(email) { email.strip.downcase }

  before_validation :set_token, on: :create
  before_validation :set_expiration, on: :create

  scope :active, -> { where("expires_at > ?", Time.current) }

  def expired?
    expires_at <= Time.current
  end

  def self.cleanup_expired
    where("expires_at <= ?", Time.current).delete_all
  end

  def self.find_valid(token)
    active.find_by(token: token)
  end

  private

  def set_token
    self.token ||= SecureRandom.urlsafe_base64(32)
  end

  def set_expiration
    self.expires_at ||= TOKEN_EXPIRY.from_now
  end
end
