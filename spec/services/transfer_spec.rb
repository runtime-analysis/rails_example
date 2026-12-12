require "rails_helper"

RSpec.describe Transfer do
  it "debits through the named direction" do
    account = create(:account, balance_cents: 1_000)

    Transfer.new(account, Money.new(400), direction: :debit).call

    expect(account.reload.balance).to eq(Money.new(600))
  end
end
