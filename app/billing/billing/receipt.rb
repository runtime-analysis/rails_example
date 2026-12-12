module Billing
  class Receipt
    attr_reader :id, :amount

    def initialize(id:, amount:, paid:)
      @id = id
      @amount = amount
      @paid = paid
    end

    def paid?
      @paid
    end
  end
end
