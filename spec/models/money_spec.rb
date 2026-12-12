require "rails_helper"

RSpec.describe Money do
  it "adds and subtracts in the same currency" do
    expect(Money.new(100) + Money.new(50) - Money.new(25)).to eq(Money.new(125))
  end

  it "scales by a factor and rounds" do
    expect(Money.new(1_000) * 1.2).to eq(Money.new(1_200))
  end

  it "formats for the ledger" do
    expect(Money.from_pennies(1_234).to_ledger_s).to eq("12.34 GBP")
  end
end
