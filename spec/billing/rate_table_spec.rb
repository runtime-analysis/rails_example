require "rails_helper"

RSpec.describe Billing::RateTable do
  it "caps the regional rate at the plan's rate" do
    expect(Billing::RateTable.for(account: build(:account, plan: "premium")).vat_for("PT")).to eq(0.1)
  end
end
