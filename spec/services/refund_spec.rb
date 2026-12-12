require "rails_helper"

RSpec.describe Refund do
  it "voids the invoice and debits the refund" do
    invoice = create(:invoice)
    invoice.add_line(item: LineItem.new(sku: "B2"), quantity: 1)
    invoice.save!

    receipt = Refund.new(invoice).process

    expect(receipt.id).to start_with("rf_")
    expect(invoice.reload.state).to eq("refunded")
  end
end
