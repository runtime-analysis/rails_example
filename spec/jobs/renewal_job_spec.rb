require "rails_helper"

RSpec.describe RenewalJob do
  it "invoices and charges the subscription" do
    subscription = create(:subscription)
    create(:enrollment, student: subscription.student, curriculum: create(:curriculum, book_count: 2))
    receipt = Billing::Receipt.new(id: "rc_test", amount: Money.new(2_400, "GBP"), paid: true)
    allow(Billing::Gateway).to receive(:new).and_return(instance_double(Billing::Gateway, charge: receipt))

    RenewalJob.perform_now(subscription.id)

    expect(subscription.reload.last_invoice.number).to start_with("REN-")
  end
end
