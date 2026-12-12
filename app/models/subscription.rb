class Subscription < ApplicationRecord
  belongs_to :account
  belongs_to :student
  belongs_to :last_invoice, class_name: "Invoice", optional: true

  def order_with(invoice)
    Order.create!(student: student, account: account, invoice: invoice, number: "SUB-#{id}-#{invoice.number}",
                  total_cents: invoice.total.cents)
  end
end
