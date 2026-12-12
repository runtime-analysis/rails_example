require "rails_helper"

RSpec.describe "Admin invoices" do
  it "voids an invoice" do
    invoice = create(:invoice)

    delete admin_invoice_path(invoice)

    expect(invoice.reload.state).to eq("void")
  end
end
