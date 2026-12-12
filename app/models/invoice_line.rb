class InvoiceLine < ApplicationRecord
  belongs_to :invoice

  def sku
    self[:sku]
  end

  def subtotal
    Money.from_pennies(unit_cents * quantity)
  end

  def total
    subtotal * (1 + invoice.tax_rate)
  end
end
