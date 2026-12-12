module Finance
  class Accounts
    RATES = { "UK" => 0.2, "PT" => 0.23, "US" => 0.0 }.freeze

    def self.rate_for(region, issued_on)
      issued_on < Date.new(2011, 1, 4) && region == "UK" ? 0.175 : RATES.fetch(region, 0.2)
    end

    def initialize(ledger: Ledger.new, audit: Audit.new)
      @ledger = ledger
      @audit = audit
    end

    def debit(account, amount, memo:)
      raise InsufficientFunds, "#{account.balance} < #{amount}" if account.balance < amount

      account.balance = account.balance - amount
      account.save!
      entry = @ledger.record(account, Money.zero - amount, memo: memo)
      @audit.log(Reporting::Formatters::Currency.new(amount).to_ledger_s)
      entry
    end

    def credit(account, amount, memo:)
      account.balance = account.balance + amount
      account.save!
      @ledger.record(account, amount, memo: memo)
    end

    def balance(account)
      account.balance
    end

    def overdrawn?(account)
      balance(account).negative?
    end
  end
end
