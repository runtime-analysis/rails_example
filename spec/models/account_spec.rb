require "rails_helper"

RSpec.describe Account do
  it "knows its plan" do
    expect(build(:account, plan: "premium").plan).to eq(Plan.new("premium"))
  end

  it "exposes its balance as money" do
    expect(build(:account, balance_cents: 500).balance).to eq(Money.from_pennies(500))
  end
end
