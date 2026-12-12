class Invoice < ApplicationRecord
  belongs_to :account
  has_many :lines, class_name: "InvoiceLine", dependent: :destroy, inverse_of: :invoice

  attr_writer :rate_table

  def self.with_rate_table(rate_table, **attributes)
    new(attributes).tap { |invoice| invoice.rate_table = rate_table }
  end

  def number
    self[:number]
  end

  def region
    self[:region]
  end

  def plan
    account.plan
  end

  def period
    issued_on..(issued_on + 30)
  end

  def add_line(item:, quantity:)
    lines.build(sku: item.sku, quantity: quantity, unit_cents: item.unit_cents)
  end

  def subtotal
    lines.map(&:subtotal).reduce(Money.zero, :+)
  end

  def total
    taxed = subtotal * (1 + rate_table.vat_for(region))
    Billing::Proration.for(self).adjust(taxed)
  end

  def rate_table
    @rate_table ||= Billing::RateTable.for(account: account)
  end

  def tax_rate
    Finance::Accounts.rate_for(region, issued_on)
  end

  def pdf
    lines.map { |line| "#{line.sku} #{line.total}" }.join("\n")
  end

  def settle
    accounts.debit(account, total, memo: number)
    update!(state: "settled")
  end

  def void!
    accounts.credit(account, total, memo: "void #{number}")
    update!(state: "void")
  end

  def apply_discount(money)
    update!(discount_cents: money.cents)
  end

  def discount
    Money.from_pennies(discount_cents)
  end

  def summary
    "#{number}: #{total}"
  end

  private

  def accounts
    Finance::Accounts.new
  end
end
