class EmailNotifier
  def deliver(invoice)
    InvoiceMailer.with(invoice: invoice).receipt.deliver_now
  end
end
