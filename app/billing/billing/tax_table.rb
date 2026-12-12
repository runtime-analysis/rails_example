module Billing
  class TaxTable
    def self.rate(region)
      TaxRules::REGIONAL.fetch(region, 0.2)
    end
  end
end
