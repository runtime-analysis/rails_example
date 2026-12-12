module Billing
  class CurrencyConverter
    def normalise(rate)
      rate.round(4)
    end
  end
end
