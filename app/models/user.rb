class User < ApplicationRecord
  has_many :md_files, dependent: :destroy
  has_many :stars, dependent: :destroy
  has_many :starred_files, through: :stars, source: :md_file
  has_many :sessions, dependent: :destroy

  validates :email, presence: true, uniqueness: { case_sensitive: false }, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :username, presence: true, uniqueness: { case_sensitive: false }, length: { minimum: 2, maximum: 30 }, format: { with: /\A[a-zA-Z0-9_]+\z/, message: "only allows letters, numbers, and underscores" }
  validates :x_handle, format: { with: /\A@?[a-zA-Z0-9_]+\z/, message: "must be a valid X handle" }, allow_blank: true

  normalizes :email, with: ->(email) { email.strip.downcase }
  normalizes :username, with: ->(username) { username.strip }
  normalizes :x_handle, with: ->(handle) { handle.strip.delete_prefix("@") }

  def to_param
    username
  end

  def total_stars_received
    md_files.sum(:stars_count)
  end

  def x_url
    "https://x.com/#{x_handle}" if x_handle.present?
  end
end
