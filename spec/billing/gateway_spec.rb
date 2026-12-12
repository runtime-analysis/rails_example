require "rails_helper"

RSpec.describe Billing::Gateway do
  it "returns a paid receipt for a positive amount" do
    receipt = Billing::Gateway.new.charge(Money.from_pennies(500))

    expect(receipt).to be_paid
  end

  it "keeps the charged amount on the receipt" do
    receipt = Billing::Gateway.new.charge(Money.from_pennies(500))

    expect(receipt.amount).to eq(Money.from_pennies(500))
  end

  it "declines a negative amount" do
    receipt = Billing::Gateway.new.charge(Money.from_pennies(-1))

    expect(receipt.id).to start_with("rc_")
    expect(receipt).not_to be_paid
  end
end
