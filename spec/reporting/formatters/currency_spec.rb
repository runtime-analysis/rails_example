require "rails_helper"

RSpec.describe Reporting::Formatters::Currency do
  it "puts the currency first" do
    expect(Reporting::Formatters::Currency.new(Money.from_pennies(1_050)).to_ledger_s).to eq("GBP 10.50")
  end
end
