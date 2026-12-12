module Billing
  class Checkout
    def initialize(gateway:, notifier:)
      @gateway = gateway
      @notifier = notifier
    end

    def complete(order)
      invoice = order.invoice || Invoice.new(account: order.account, number: order.number, issued_on: Date.current)
      card = Card.for(order.account)
      receipt = @gateway.charge(order.total)
      Finance::Accounts.new.debit(order.account, order.total, memo: "#{order.number} #{card.masked}")
      invoice.save! if invoice.new_record?
      Proration.for(invoice).amount
      @notifier.deliver(invoice)
      Curriculum.for(order.student).unlock_paid_books(order.student)
      receipt
    end
  end
end
