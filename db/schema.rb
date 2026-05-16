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

ActiveRecord::Schema[8.1].define(version: 2026_05_13_163252) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "active_storage_attachments", force: :cascade do |t|
    t.bigint "blob_id", null: false
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.bigint "record_id", null: false
    t.string "record_type", null: false
    t.index ["blob_id"], name: "index_active_storage_attachments_on_blob_id"
    t.index ["record_type", "record_id", "name", "blob_id"], name: "index_active_storage_attachments_uniqueness", unique: true
  end

  create_table "active_storage_blobs", force: :cascade do |t|
    t.bigint "byte_size", null: false
    t.string "checksum"
    t.string "content_type"
    t.datetime "created_at", null: false
    t.string "filename", null: false
    t.string "key", null: false
    t.text "metadata"
    t.string "service_name", null: false
    t.index ["key"], name: "index_active_storage_blobs_on_key", unique: true
  end

  create_table "active_storage_variant_records", force: :cascade do |t|
    t.bigint "blob_id", null: false
    t.string "variation_digest", null: false
    t.index ["blob_id", "variation_digest"], name: "index_active_storage_variant_records_uniqueness", unique: true
  end

  create_table "admins", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "current_sign_in_at"
    t.string "current_sign_in_ip"
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "first_name"
    t.string "last_name"
    t.datetime "last_sign_in_at"
    t.string "last_sign_in_ip"
    t.datetime "remember_created_at"
    t.datetime "reset_password_sent_at"
    t.string "reset_password_token"
    t.integer "sign_in_count", default: 0, null: false
    t.string "status", default: "active"
    t.boolean "super_admin", default: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_admins_on_email", unique: true
    t.index ["reset_password_token"], name: "index_admins_on_reset_password_token", unique: true
  end

  create_table "animal_types", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "icon"
    t.string "name"
    t.datetime "updated_at", null: false
  end

  create_table "breeds", force: :cascade do |t|
    t.bigint "animal_type_id", null: false
    t.datetime "created_at", null: false
    t.text "description"
    t.string "name"
    t.datetime "updated_at", null: false
    t.index ["animal_type_id"], name: "index_breeds_on_animal_type_id"
  end

  create_table "pet_photos", force: :cascade do |t|
    t.string "caption"
    t.datetime "created_at", null: false
    t.boolean "is_primary"
    t.bigint "pet_id", null: false
    t.datetime "updated_at", null: false
    t.index ["pet_id"], name: "index_pet_photos_on_pet_id"
  end

  create_table "pet_vaccines", force: :cascade do |t|
    t.date "administered_date"
    t.datetime "created_at", null: false
    t.date "next_dose_date"
    t.text "notes"
    t.bigint "pet_id", null: false
    t.string "status"
    t.datetime "updated_at", null: false
    t.bigint "vaccine_id", null: false
    t.string "veterinarian_name"
    t.index ["pet_id"], name: "index_pet_vaccines_on_pet_id"
    t.index ["vaccine_id"], name: "index_pet_vaccines_on_vaccine_id"
  end

  create_table "pets", force: :cascade do |t|
    t.bigint "animal_type_id", null: false
    t.date "birth_date"
    t.bigint "breed_id", null: false
    t.string "color"
    t.datetime "created_at", null: false
    t.text "description"
    t.string "name"
    t.string "status"
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.decimal "weight"
    t.index ["animal_type_id"], name: "index_pets_on_animal_type_id"
    t.index ["breed_id"], name: "index_pets_on_breed_id"
    t.index ["user_id"], name: "index_pets_on_user_id"
  end

  create_table "residences", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.text "description"
    t.string "name"
    t.datetime "updated_at", null: false
  end

  create_table "users", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "current_sign_in_at"
    t.string "current_sign_in_ip"
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "first_name"
    t.string "last_name"
    t.datetime "last_sign_in_at"
    t.string "last_sign_in_ip"
    t.string "phone"
    t.datetime "remember_created_at"
    t.datetime "reset_password_sent_at"
    t.string "reset_password_token"
    t.bigint "residence_id", null: false
    t.integer "sign_in_count", default: 0, null: false
    t.string "status", default: "active"
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
    t.index ["residence_id"], name: "index_users_on_residence_id"
  end

  create_table "vaccines", force: :cascade do |t|
    t.bigint "animal_type_id", null: false
    t.datetime "created_at", null: false
    t.text "description"
    t.string "name"
    t.integer "recommended_age_months"
    t.datetime "updated_at", null: false
    t.index ["animal_type_id"], name: "index_vaccines_on_animal_type_id"
  end

  add_foreign_key "active_storage_attachments", "active_storage_blobs", column: "blob_id"
  add_foreign_key "active_storage_variant_records", "active_storage_blobs", column: "blob_id"
  add_foreign_key "breeds", "animal_types"
  add_foreign_key "pet_photos", "pets"
  add_foreign_key "pet_vaccines", "pets"
  add_foreign_key "pet_vaccines", "vaccines"
  add_foreign_key "pets", "animal_types"
  add_foreign_key "pets", "breeds"
  add_foreign_key "pets", "users"
  add_foreign_key "users", "residences"
  add_foreign_key "vaccines", "animal_types"
end
