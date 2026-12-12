class RenewalJob < ApplicationJob
  def perform(subscription_id)
    subscription = Subscription.find(subscription_id)
    invoice = Invoice.with_rate_table(Billing::RateTable.for(account: subscription.account),
                                      account: subscription.account, issued_on: Date.current,
                                      number: "REN-#{subscription_id}-#{SecureRandom.hex(2)}")
    invoice.add_line(item: LineItem.new(sku: "A1"), quantity: 1)
    invoice.save!
    Billing::Checkout.new(gateway: Billing::Gateway.new, notifier: NullNotifier.new).complete(subscription.order_with(invoice))
    subscription.update!(last_invoice: invoice)
  end
end
