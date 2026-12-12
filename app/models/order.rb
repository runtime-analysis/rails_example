class Order < ApplicationRecord
  belongs_to :student
  belongs_to :account
  belongs_to :invoice, optional: true

  def number
    self[:number]
  end

  def total
    Money.new(total_cents, account.currency)
  end
end
