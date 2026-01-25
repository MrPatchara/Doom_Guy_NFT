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

ActiveRecord::Schema[8.1].define(version: 2026_01_25_180000) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "character_equipment", force: :cascade do |t|
    t.bigint "character_id", null: false
    t.datetime "created_at", null: false
    t.bigint "equipment_id", null: false
    t.integer "quantity", default: 1
    t.integer "slot_position", default: 0
    t.string "slot_type", null: false
    t.datetime "updated_at", null: false
    t.index ["character_id", "slot_type", "slot_position"], name: "index_character_equipment_slots"
    t.index ["character_id", "slot_type"], name: "index_character_equipment_on_character_id_and_slot_type"
    t.index ["character_id"], name: "index_character_equipment_on_character_id"
    t.index ["equipment_id"], name: "index_character_equipment_on_equipment_id"
  end

  create_table "characters", force: :cascade do |t|
    t.decimal "balance", precision: 18, scale: 2, default: "0.0", null: false
    t.string "character_name"
    t.datetime "created_at", null: false
    t.string "gender"
    t.datetime "updated_at", null: false
    t.string "wallet_address"
    t.index ["wallet_address"], name: "index_characters_on_wallet_address", unique: true
  end

  create_table "equipment", force: :cascade do |t|
    t.integer "algorithm_bonus", default: 0
    t.integer "attack_bonus", default: 0
    t.integer "avoid_bonus", default: 0
    t.integer "base_equipment_id"
    t.integer "brain_bonus", default: 0
    t.integer "caffeine_bonus", default: 0
    t.integer "coding_bonus", default: 0
    t.datetime "created_at", null: false
    t.integer "defend_bonus", default: 0
    t.text "description"
    t.decimal "enhancement_bonus_percentage", precision: 5, scale: 2
    t.integer "enhancement_level", default: 0
    t.string "equipment_type", null: false
    t.integer "hp_bonus", default: 0
    t.string "image_path"
    t.integer "knowledge_bonus", default: 0
    t.integer "luck_bonus", default: 0
    t.string "name", null: false
    t.string "rarity"
    t.string "special_ability"
    t.text "special_ability_description"
    t.datetime "updated_at", null: false
    t.index ["base_equipment_id"], name: "index_equipment_on_base_equipment_id"
    t.index ["enhancement_level"], name: "index_equipment_on_enhancement_level"
    t.index ["equipment_type"], name: "index_equipment_on_equipment_type"
    t.index ["rarity"], name: "index_equipment_on_rarity"
  end

  add_foreign_key "character_equipment", "characters"
  add_foreign_key "character_equipment", "equipment"
end
