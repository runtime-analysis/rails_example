class Cancellation
  def initialize(subscription)
    @subscription = subscription
  end

  def call
    invoice = @subscription.last_invoice
    Refund.new(invoice).process if invoice
    invoice&.void!
    @subscription.update!(state: "cancelled")
    @subscription.student.current_enrollment&.withdraw
  end
end
