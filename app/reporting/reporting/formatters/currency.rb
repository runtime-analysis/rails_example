module Reporting
  module Formatters
    class Currency
      def initialize(money)
        @money = money
      end

      def to_ledger_s
        format("%s %.2f", @money.currency, @money.cents / 100.0)
      end
    end
  end
end
