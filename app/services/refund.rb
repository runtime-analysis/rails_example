class Refund
  def initialize(invoice)
    @invoice = invoice
  end

  def process
    @invoice.void!
    receipt = Billing::Gateway.new.refund(@invoice.total)
    entry = ledger.debit(@invoice.account, @invoice.total, memo: "refund #{@invoice.number}")
    @invoice.update!(state: "refunded") if entry.reference
    receipt
  end

  private

  def ledger
    Finance::Accounts.new
  end
end
