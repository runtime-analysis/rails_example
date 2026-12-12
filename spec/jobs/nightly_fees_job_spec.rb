require "rails_helper"

RSpec.describe NightlyFeesJob do
  it "charges every account its fee" do
    account = create(:account, balance_cents: 1_000)

    NightlyFeesJob.perform_now

    expect(account.reload.balance).to eq(Money.new(750))
  end
end
