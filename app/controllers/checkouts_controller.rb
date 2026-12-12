class CheckoutsController < ApplicationController
  def create
    order = Order.find(params[:order_id])
    checkout = Billing::Checkout.new(gateway: Billing::Gateway.new, notifier: EmailNotifier.new)
    receipt = checkout.complete(order)
    render plain: "#{receipt.id} #{receipt.paid? ? 'paid' : 'declined'}"
  end
end
