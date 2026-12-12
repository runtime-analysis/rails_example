module Billing
  class TaxRules
    REGIONAL = { "UK" => 0.2, "PT" => 0.23, "US" => 0.0 }.freeze

    def self.for(plan)
      new(plan.vat_rate)
    end

    def initialize(plan_rate)
      @plan_rate = plan_rate
    end

    def rate_for(region)
      [REGIONAL.fetch(region, 0.2), @plan_rate].min
    end
  end
end
