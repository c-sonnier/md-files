# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_01_07_111517) do
  create_table "categories", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.text "description"
    t.string "name", null: false
    t.integer "position", default: 0, null: false
    t.string "slug", null: false
    t.datetime "updated_at", null: false
    t.index ["position"], name: "index_categories_on_position"
    t.index ["slug"], name: "index_categories_on_slug", unique: true
  end

  create_table "md_file_tags", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "md_file_id", null: false
    t.integer "tag_id", null: false
    t.datetime "updated_at", null: false
    t.index ["md_file_id", "tag_id"], name: "index_md_file_tags_on_md_file_id_and_tag_id", unique: true
    t.index ["md_file_id"], name: "index_md_file_tags_on_md_file_id"
    t.index ["tag_id"], name: "index_md_file_tags_on_tag_id"
  end

  create_table "md_files", force: :cascade do |t|
    t.integer "category_id", null: false
    t.text "content", null: false
    t.datetime "created_at", null: false
    t.text "description"
    t.integer "stars_count", default: 0, null: false
    t.string "title", null: false
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.index ["category_id"], name: "index_md_files_on_category_id"
    t.index ["created_at"], name: "index_md_files_on_created_at"
    t.index ["stars_count"], name: "index_md_files_on_stars_count"
    t.index ["user_id"], name: "index_md_files_on_user_id"
  end

  create_table "sessions", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "expires_at", null: false
    t.string "ip_address"
    t.string "token", null: false
    t.datetime "updated_at", null: false
    t.string "user_agent"
    t.integer "user_id", null: false
    t.index ["expires_at"], name: "index_sessions_on_expires_at"
    t.index ["token"], name: "index_sessions_on_token", unique: true
    t.index ["user_id"], name: "index_sessions_on_user_id"
  end

  create_table "sign_in_tokens", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email", null: false
    t.datetime "expires_at", null: false
    t.string "token", null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_sign_in_tokens_on_email"
    t.index ["expires_at"], name: "index_sign_in_tokens_on_expires_at"
    t.index ["token"], name: "index_sign_in_tokens_on_token", unique: true
  end

  create_table "stars", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "md_file_id", null: false
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.index ["md_file_id"], name: "index_stars_on_md_file_id"
    t.index ["user_id", "md_file_id"], name: "index_stars_on_user_id_and_md_file_id", unique: true
    t.index ["user_id"], name: "index_stars_on_user_id"
  end

  create_table "tags", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.datetime "updated_at", null: false
    t.index ["name"], name: "index_tags_on_name", unique: true
  end

  create_table "users", force: :cascade do |t|
    t.boolean "admin", default: false, null: false
    t.text "bio"
    t.datetime "created_at", null: false
    t.string "email", null: false
    t.datetime "updated_at", null: false
    t.string "username", null: false
    t.string "x_handle"
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["username"], name: "index_users_on_username", unique: true
  end

  add_foreign_key "md_file_tags", "md_files"
  add_foreign_key "md_file_tags", "tags"
  add_foreign_key "md_files", "categories"
  add_foreign_key "md_files", "users"
  add_foreign_key "sessions", "users"
  add_foreign_key "stars", "md_files"
  add_foreign_key "stars", "users"
end
