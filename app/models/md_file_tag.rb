class MdFileTag < ApplicationRecord
  belongs_to :md_file
  belongs_to :tag

  validates :md_file_id, uniqueness: { scope: :tag_id }
end
