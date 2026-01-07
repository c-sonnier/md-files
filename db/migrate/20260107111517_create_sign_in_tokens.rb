class CreateSignInTokens < ActiveRecord::Migration[8.1]
  def change
    create_table :sign_in_tokens do |t|
      t.string :email, null: false
      t.string :token, null: false
      t.datetime :expires_at, null: false

      t.timestamps
    end
    add_index :sign_in_tokens, :token, unique: true
    add_index :sign_in_tokens, :email
    add_index :sign_in_tokens, :expires_at
  end
end
