module Billing
  class RateTable
    def self.for(account:)
      new(TaxRules.for(account.plan), CurrencyConverter.new, RateCache.instance)
    end

    def initialize(rules, converter, cache)
      @rules = rules
      @converter = converter
      @cache = cache
    end

    def vat_for(region)
      @cache.fetch(region) { @converter.normalise(@rules.rate_for(region)) }
    end
  end
end
