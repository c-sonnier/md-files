class CreateMdFiles < ActiveRecord::Migration[8.1]
  def change
    create_table :md_files do |t|
      t.string :title, null: false
      t.text :description
      t.text :content, null: false
      t.references :user, null: false, foreign_key: true
      t.references :category, null: false, foreign_key: true
      t.integer :stars_count, null: false, default: 0

      t.timestamps
    end
    add_index :md_files, :created_at
    add_index :md_files, :stars_count
  end
end
