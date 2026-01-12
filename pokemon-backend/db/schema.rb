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

ActiveRecord::Schema[7.1].define(version: 2026_01_11_000002) do
  create_table "pokemon_caches", force: :cascade do |t|
    t.integer "pokemon_id", null: false
    t.string "name", null: false
    t.string "image"
    t.json "types", default: []
    t.json "abilities", default: []
    t.json "moves", default: []
    t.json "forms", default: []
    t.json "stats", default: []
    t.integer "height"
    t.integer "weight"
    t.datetime "expires_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["expires_at"], name: "index_pokemon_caches_on_expires_at"
    t.index ["name"], name: "index_pokemon_caches_on_name"
    t.index ["pokemon_id"], name: "index_pokemon_caches_on_pokemon_id", unique: true
  end

  create_table "users", force: :cascade do |t|
    t.string "username", null: false
    t.string "password_digest", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["username"], name: "index_users_on_username", unique: true
  end

end
