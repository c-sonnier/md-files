class MdFile < ApplicationRecord
  belongs_to :user
  belongs_to :category
  has_many :stars, dependent: :destroy
  has_many :starred_by_users, through: :stars, source: :user
  has_many :md_file_tags, dependent: :destroy
  has_many :tags, through: :md_file_tags

  validates :title, presence: true, length: { maximum: 200 }
  validates :content, presence: true, length: { maximum: 500_000 }
  validates :description, length: { maximum: 500 }

  scope :recent, -> { order(created_at: :desc) }
  scope :popular, -> { order(stars_count: :desc) }
  scope :by_category, ->(category) { where(category: category) }
  scope :search, ->(query) {
    sanitized = sanitize_sql_like(query)
    where("title LIKE :q OR description LIKE :q", q: "%#{sanitized}%")
  }

  def starred_by?(user)
    return false unless user
    stars.exists?(user: user)
  end
end
