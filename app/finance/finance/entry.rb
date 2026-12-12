module Finance
  class Entry < ApplicationRecord
    self.table_name = "finance_entries"

    belongs_to :account

    def reference
      self[:reference]
    end

    def amount
      Money.new(amount_cents, account.currency)
    end
  end
end
