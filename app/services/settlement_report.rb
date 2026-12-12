class SettlementReport
  def initialize(account, bank: Billing::Bank.new)
    @account = account
    @bank = bank
  end

  def lines
    @account.invoices.map { |invoice| "#{invoice.number} #{status_of(invoice)}" }
  end

  private

  def status_of(invoice)
    @bank.settled?(invoice.number) ? "settled" : "open"
  end
end
