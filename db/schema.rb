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

ActiveRecord::Schema[8.1].define(version: 2026_09_30_000000) do
  create_table "accounts", force: :cascade do |t|
    t.integer "student_id", null: false
    t.string "plan", default: "standard", null: false
    t.integer "balance_cents", default: 0, null: false
    t.string "currency", default: "GBP", null: false
    t.string "region", default: "UK", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["student_id"], name: "index_accounts_on_student_id"
  end

  create_table "authors", force: :cascade do |t|
    t.string "name", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "books", force: :cascade do |t|
    t.integer "curriculum_id", null: false
    t.integer "author_id", null: false
    t.integer "prerequisite_id"
    t.string "title", null: false
    t.integer "position", null: false
    t.integer "level", default: 1, null: false
    t.integer "weeks", default: 4, null: false
    t.integer "chapters", default: 8, null: false
    t.integer "price_cents", default: 1200, null: false
    t.boolean "released", default: true, null: false
    t.boolean "archived", default: false, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["author_id"], name: "index_books_on_author_id"
    t.index ["curriculum_id"], name: "index_books_on_curriculum_id"
    t.index ["prerequisite_id"], name: "index_books_on_prerequisite_id"
  end

  create_table "completions", force: :cascade do |t|
    t.integer "enrollment_id", null: false
    t.integer "book_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["book_id"], name: "index_completions_on_book_id"
    t.index ["enrollment_id"], name: "index_completions_on_enrollment_id"
  end

  create_table "curricula", force: :cascade do |t|
    t.string "name", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "enrollments", force: :cascade do |t|
    t.integer "student_id", null: false
    t.integer "curriculum_id", null: false
    t.integer "current_book_id"
    t.string "state", default: "active", null: false
    t.datetime "withdrawn_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["current_book_id"], name: "index_enrollments_on_current_book_id"
    t.index ["curriculum_id"], name: "index_enrollments_on_curriculum_id"
    t.index ["student_id"], name: "index_enrollments_on_student_id"
  end

  create_table "finance_entries", force: :cascade do |t|
    t.integer "account_id", null: false
    t.integer "amount_cents", null: false
    t.string "memo"
    t.string "reference", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["account_id"], name: "index_finance_entries_on_account_id"
  end

  create_table "invoice_lines", force: :cascade do |t|
    t.integer "invoice_id", null: false
    t.string "sku", null: false
    t.integer "quantity", default: 1, null: false
    t.integer "unit_cents", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["invoice_id"], name: "index_invoice_lines_on_invoice_id"
  end

  create_table "invoices", force: :cascade do |t|
    t.integer "account_id", null: false
    t.string "number", null: false
    t.string "state", default: "open", null: false
    t.string "region", default: "UK", null: false
    t.date "issued_on", null: false
    t.integer "discount_cents", default: 0, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["account_id"], name: "index_invoices_on_account_id"
  end

  create_table "orders", force: :cascade do |t|
    t.integer "student_id", null: false
    t.integer "account_id", null: false
    t.integer "invoice_id"
    t.string "number", null: false
    t.integer "total_cents", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["account_id"], name: "index_orders_on_account_id"
    t.index ["invoice_id"], name: "index_orders_on_invoice_id"
    t.index ["student_id"], name: "index_orders_on_student_id"
  end

  create_table "students", force: :cascade do |t|
    t.string "name", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "subscriptions", force: :cascade do |t|
    t.integer "account_id", null: false
    t.integer "student_id", null: false
    t.integer "last_invoice_id"
    t.string "state", default: "active", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["account_id"], name: "index_subscriptions_on_account_id"
    t.index ["last_invoice_id"], name: "index_subscriptions_on_last_invoice_id"
    t.index ["student_id"], name: "index_subscriptions_on_student_id"
  end

  create_table "unlocks", force: :cascade do |t|
    t.integer "enrollment_id", null: false
    t.integer "book_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["book_id"], name: "index_unlocks_on_book_id"
    t.index ["enrollment_id"], name: "index_unlocks_on_enrollment_id"
  end

  add_foreign_key "accounts", "students"
  add_foreign_key "books", "authors"
  add_foreign_key "books", "books", column: "prerequisite_id"
  add_foreign_key "books", "curricula"
  add_foreign_key "completions", "books"
  add_foreign_key "completions", "enrollments"
  add_foreign_key "enrollments", "books", column: "current_book_id"
  add_foreign_key "enrollments", "curricula"
  add_foreign_key "enrollments", "students"
  add_foreign_key "finance_entries", "accounts"
  add_foreign_key "invoice_lines", "invoices"
  add_foreign_key "invoices", "accounts"
  add_foreign_key "orders", "accounts"
  add_foreign_key "orders", "invoices"
  add_foreign_key "orders", "students"
  add_foreign_key "subscriptions", "accounts"
  add_foreign_key "subscriptions", "invoices", column: "last_invoice_id"
  add_foreign_key "subscriptions", "students"
  add_foreign_key "unlocks", "books"
  add_foreign_key "unlocks", "enrollments"
end
