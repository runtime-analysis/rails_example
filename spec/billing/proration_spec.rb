require "rails_helper"

RSpec.describe Billing::Proration do
  it "is zero for an invoice with no lines" do
    invoice = create(:invoice)

    expect(Billing::Proration.for(invoice).amount).to eq(Money.zero)
  end

  it "adjusts a total down by the prorated amount" do
    invoice = create(:invoice)
    invoice.add_line(item: LineItem.new(sku: "A1"), quantity: 1)

    expect(Billing::Proration.for(invoice).adjust(Money.from_pennies(1_440))).to be < Money.from_pennies(1_441)
  end
end
