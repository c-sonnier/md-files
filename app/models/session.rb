class Session < ApplicationRecord
  belongs_to :user

  validates :token, presence: true, uniqueness: true
  validates :expires_at, presence: true

  before_validation :set_token, on: :create
  before_validation :set_expiration, on: :create

  scope :active, -> { where("expires_at > ?", Time.current) }

  def expired?
    expires_at <= Time.current
  end

  def self.cleanup_expired
    where("expires_at <= ?", Time.current).delete_all
  end

  private

  def set_token
    self.token ||= SecureRandom.urlsafe_base64(32)
  end

  def set_expiration
    self.expires_at ||= 30.days.from_now
  end
end
