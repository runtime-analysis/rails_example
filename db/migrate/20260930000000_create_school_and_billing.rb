class CreateSchoolAndBilling < ActiveRecord::Migration[8.1]
  def change
    create_table :students do |t|
      t.string :name, null: false
      t.timestamps
    end

    create_table :authors do |t|
      t.string :name, null: false
      t.timestamps
    end

    create_table :curricula do |t|
      t.string :name, null: false
      t.timestamps
    end

    create_table :books do |t|
      t.references :curriculum, null: false, foreign_key: true
      t.references :author, null: false, foreign_key: true
      t.references :prerequisite, foreign_key: { to_table: :books }
      t.string :title, null: false
      t.integer :position, null: false
      t.integer :level, null: false, default: 1
      t.integer :weeks, null: false, default: 4
      t.integer :chapters, null: false, default: 8
      t.integer :price_cents, null: false, default: 1200
      t.boolean :released, null: false, default: true
      t.boolean :archived, null: false, default: false
      t.timestamps
    end

    create_table :enrollments do |t|
      t.references :student, null: false, foreign_key: true
      t.references :curriculum, null: false, foreign_key: true
      t.references :current_book, foreign_key: { to_table: :books }
      t.string :state, null: false, default: "active"
      t.datetime :withdrawn_at
      t.timestamps
    end

    create_table :completions do |t|
      t.references :enrollment, null: false, foreign_key: true
      t.references :book, null: false, foreign_key: true
      t.timestamps
    end

    create_table :unlocks do |t|
      t.references :enrollment, null: false, foreign_key: true
      t.references :book, null: false, foreign_key: true
      t.timestamps
    end

    create_table :accounts do |t|
      t.references :student, null: false, foreign_key: true
      t.string :plan, null: false, default: "standard"
      t.integer :balance_cents, null: false, default: 0
      t.string :currency, null: false, default: "GBP"
      t.string :region, null: false, default: "UK"
      t.timestamps
    end

    create_table :invoices do |t|
      t.references :account, null: false, foreign_key: true
      t.string :number, null: false
      t.string :state, null: false, default: "open"
      t.string :region, null: false, default: "UK"
      t.date :issued_on, null: false
      t.integer :discount_cents, null: false, default: 0
      t.timestamps
    end

    create_table :invoice_lines do |t|
      t.references :invoice, null: false, foreign_key: true
      t.string :sku, null: false
      t.integer :quantity, null: false, default: 1
      t.integer :unit_cents, null: false
      t.timestamps
    end

    create_table :finance_entries do |t|
      t.references :account, null: false, foreign_key: true
      t.integer :amount_cents, null: false
      t.string :memo
      t.string :reference, null: false
      t.timestamps
    end

    create_table :orders do |t|
      t.references :student, null: false, foreign_key: true
      t.references :account, null: false, foreign_key: true
      t.references :invoice, foreign_key: true
      t.string :number, null: false
      t.integer :total_cents, null: false
      t.timestamps
    end

    create_table :subscriptions do |t|
      t.references :account, null: false, foreign_key: true
      t.references :student, null: false, foreign_key: true
      t.references :last_invoice, foreign_key: { to_table: :invoices }
      t.string :state, null: false, default: "active"
      t.timestamps
    end
  end
end
