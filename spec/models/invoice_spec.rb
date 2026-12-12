require "rails_helper"

RSpec.describe Invoice do
  let(:account) { create(:account, plan: "standard") }

  it "adds VAT to the total" do
    invoice = Invoice.new(account: account, number: "INV-1", issued_on: Date.current)
    invoice.add_line(item: LineItem.new(sku: "A1"), quantity: 2)

    expect(invoice.total).to eq(Money.new(2_880, "GBP"))
  end

  it "totals the lines with an injected rate table" do
    rate_table = instance_double(Billing::RateTable, vat_for: 0.2)
    invoice = Invoice.with_rate_table(rate_table, account: account, number: "INV-2", issued_on: Date.current)
    invoice.add_line(item: LineItem.new(sku: "A1"), quantity: 2)

    expect(invoice.total).to eq(Money.new(2_880, "GBP"))
  end

  it "settles by debiting the account" do
    invoice = create(:invoice, account: account)
    invoice.add_line(item: LineItem.new(sku: "B2"), quantity: 1)
    invoice.save!

    expect { invoice.settle }.to change { account.reload.balance_cents }.by(-960)
  end

  it "voids by crediting the account back" do
    invoice = create(:invoice, account: account)
    invoice.add_line(item: LineItem.new(sku: "B2"), quantity: 1)
    invoice.save!

    expect { invoice.void! }.to change { account.reload.balance_cents }.by(960)
  end

  it "applies a discount" do
    invoice = create(:invoice, account: account)
    invoice.apply_discount(Money.from_pennies(100))

    expect(invoice.discount).to eq(Money.from_pennies(100))
  end

  it "renders a pdf line per item" do
    invoice = create(:invoice, account: account)
    invoice.add_line(item: LineItem.new(sku: "A1"), quantity: 1)
    invoice.add_line(item: LineItem.new(sku: "B2"), quantity: 1)

    expect(invoice.pdf.lines.size).to eq(2)
  end
end
