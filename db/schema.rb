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

ActiveRecord::Schema[8.0].define(version: 2025_06_27_040718) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "conversations", force: :cascade do |t|
    t.bigint "workspace_id", null: false
    t.bigint "created_by_id", null: false
    t.integer "visibility"
    t.jsonb "settings", default: {}
    t.datetime "last_message_at"
    t.datetime "archived_at"
    t.datetime "deleted_at"
    t.string "name"
    t.text "description"
    t.integer "messages_count", default: 0
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["created_by_id"], name: "index_conversations_on_created_by_id"
    t.index ["workspace_id"], name: "index_conversations_on_workspace_id"
  end

  create_table "credentials", force: :cascade do |t|
    t.bigint "person_id", null: false
    t.string "context"
    t.string "identifier"
    t.string "challenge_digest"
    t.jsonb "supplemental"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["person_id"], name: "index_credentials_on_person_id"
  end

  create_table "memberships", force: :cascade do |t|
    t.bigint "workspace_id", null: false
    t.bigint "person_id", null: false
    t.bigint "invited_by_id"
    t.string "alias"
    t.string "avatar"
    t.jsonb "settings", default: {}
    t.integer "role", default: 0
    t.boolean "active", default: true
    t.boolean "pending", default: false
    t.boolean "suspended", default: false
    t.datetime "invited_at"
    t.datetime "joined_at"
    t.datetime "viewed_at"
    t.boolean "hidden", default: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["invited_by_id"], name: "index_memberships_on_invited_by_id"
    t.index ["person_id"], name: "index_memberships_on_person_id"
    t.index ["workspace_id"], name: "index_memberships_on_workspace_id"
  end

  create_table "messages", force: :cascade do |t|
    t.bigint "conversation_id", null: false
    t.bigint "participation_id"
    t.text "content"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["conversation_id"], name: "index_messages_on_conversation_id"
    t.index ["participation_id"], name: "index_messages_on_participation_id"
  end

  create_table "organizations", force: :cascade do |t|
    t.string "name"
    t.text "description"
    t.jsonb "settings", default: {}
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "participations", force: :cascade do |t|
    t.bigint "conversation_id", null: false
    t.bigint "membership_id", null: false
    t.bigint "invited_by_id"
    t.datetime "removed_at"
    t.bigint "removed_by_id"
    t.integer "removal_reason"
    t.jsonb "settings", default: {}
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["conversation_id"], name: "index_participations_on_conversation_id"
    t.index ["invited_by_id"], name: "index_participations_on_invited_by_id"
    t.index ["membership_id"], name: "index_participations_on_membership_id"
    t.index ["removed_by_id"], name: "index_participations_on_removed_by_id"
  end

  create_table "people", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "workspaces", force: :cascade do |t|
    t.bigint "organization_id", null: false
    t.string "name"
    t.text "description"
    t.jsonb "settings", default: {}
    t.integer "visibility", default: 0
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organization_id"], name: "index_workspaces_on_organization_id"
  end

  add_foreign_key "conversations", "memberships", column: "created_by_id"
  add_foreign_key "conversations", "workspaces"
  add_foreign_key "credentials", "people"
  add_foreign_key "memberships", "people"
  add_foreign_key "memberships", "people", column: "invited_by_id"
  add_foreign_key "memberships", "workspaces"
  add_foreign_key "messages", "conversations"
  add_foreign_key "messages", "participations"
  add_foreign_key "participations", "conversations"
  add_foreign_key "participations", "memberships"
  add_foreign_key "participations", "memberships", column: "invited_by_id"
  add_foreign_key "participations", "memberships", column: "removed_by_id"
  add_foreign_key "workspaces", "organizations"
end
