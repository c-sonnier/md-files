class Tag < ApplicationRecord
  has_many :md_file_tags, dependent: :destroy
  has_many :md_files, through: :md_file_tags

  validates :name, presence: true, uniqueness: { case_sensitive: false }, length: { maximum: 50 }

  normalizes :name, with: ->(name) { name.strip.downcase }

  scope :popular, -> { left_joins(:md_file_tags).group(:id).order("COUNT(md_file_tags.id) DESC") }

  def self.find_or_create_by_names(names)
    names.map { |name| find_or_create_by(name: name.strip.downcase) }
  end
end
