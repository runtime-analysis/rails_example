require "rails_helper"

RSpec.describe FeeSchedule do
  it "charges the plan's monthly fee" do
    account = create(:account, plan: "standard", balance_cents: 1_000)

    FeeSchedule.new.charge(account)

    expect(account.reload.balance).to eq(Money.new(750))
  end
end
