module Billing
  class Gateway
    def charge(amount)
      Receipt.new(id: "rc_#{SecureRandom.hex(4)}", amount: amount, paid: !amount.negative?)
    end

    def refund(amount)
      Receipt.new(id: "rf_#{SecureRandom.hex(4)}", amount: amount, paid: true)
    end
  end
end
