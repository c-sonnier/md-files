class CreateMdFileTags < ActiveRecord::Migration[8.1]
  def change
    create_table :md_file_tags do |t|
      t.references :md_file, null: false, foreign_key: true
      t.references :tag, null: false, foreign_key: true

      t.timestamps
    end
    add_index :md_file_tags, [:md_file_id, :tag_id], unique: true
  end
end
