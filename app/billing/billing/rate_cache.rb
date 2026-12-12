module Billing
  class RateCache
    def self.instance
      @instance ||= new
    end

    def self.warm(student)
      instance.fetch(student.account&.region || "UK") { 0.2 }
    end

    def initialize
      @rates = {}
    end

    def fetch(region)
      @rates[region] ||= yield
    end
  end
end
