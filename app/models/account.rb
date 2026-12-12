class Account < ApplicationRecord
  belongs_to :student
  has_many :invoices, dependent: :destroy
  has_many :entries, class_name: "Finance::Entry", dependent: :destroy
  has_many :subscriptions, dependent: :destroy

  def plan
    Plan.new(self[:plan])
  end

  def balance
    Money.new(balance_cents, currency)
  end

  def balance=(money)
    self.balance_cents = money.cents
  end

  def region
    self[:region]
  end
end
