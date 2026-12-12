module Billing
  class Proration
    CREDIT = 0.5

    def self.for(invoice)
      new(invoice.plan, invoice.period, invoice.lines)
    end

    def initialize(plan, period, lines)
      @plan = plan
      @period = period
      @lines = lines
    end

    def adjust(money)
      money - amount
    end

    def amount
      return Money.zero if @lines.empty?

      elapsed = [(Date.current - @period.begin).to_i, 30].min
      fraction = elapsed / 30.0
      @lines.map(&:subtotal).reduce(Money.zero, :+) * (fraction * CREDIT)
    end
  end
end
