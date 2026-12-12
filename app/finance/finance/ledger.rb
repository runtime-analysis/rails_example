module Finance
  class Ledger
    def record(account, amount, memo:)
      Entry.create!(account: account, amount_cents: amount.cents, memo: memo, reference: "en_#{SecureRandom.hex(4)}")
    end
  end
end
