class Star < ApplicationRecord
  belongs_to :user
  belongs_to :md_file, counter_cache: true

  validates :user_id, uniqueness: { scope: :md_file_id, message: "has already starred this file" }
end
