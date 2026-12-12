module Billing
  class Card
    def self.for(account)
      new("4242#{account.id.to_s.rjust(12, '0')}")
    end

    attr_reader :number

    def initialize(number)
      @number = number
    end

    def masked
      "**** #{number[-4..]}"
    end
  end
end
