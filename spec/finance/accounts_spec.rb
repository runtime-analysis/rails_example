require "rails_helper"

RSpec.describe Finance::Accounts do
  let(:account) { create(:account, balance_cents: 500) }

  it "refuses to debit more than the balance" do
    expect { Finance::Accounts.new.debit(account, Money.new(900), memo: "too much") }
      .to raise_error(Finance::InsufficientFunds)
  end

  it "records an entry for a debit" do
    entry = Finance::Accounts.new.debit(account, Money.new(200), memo: "ok")

    expect(entry.reference).to start_with("en_")
    expect(account.reload.balance).to eq(Money.new(300))
  end

  it "credits back" do
    Finance::Accounts.new.credit(account, Money.new(100), memo: "refund")

    expect(account.reload.balance).to eq(Money.new(600))
  end

  it "knows the VAT rate for a region and date" do
    expect(Finance::Accounts.rate_for("UK", Date.new(2010, 6, 1))).to eq(0.175)
  end
end
