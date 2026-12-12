require "rails_helper"

RSpec.describe "Subscriptions" do
  it "cancels a subscription and voids its last invoice" do
    subscription = create(:subscription)
    invoice = create(:invoice, account: subscription.account)
    subscription.update!(last_invoice: invoice)

    post cancel_subscription_path(subscription)

    expect(subscription.reload.state).to eq("cancelled")
    expect(invoice.reload.state).to eq("void")
  end
end
