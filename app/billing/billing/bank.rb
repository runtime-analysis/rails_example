module Billing
  class Bank
    def settled?(reference)
      reference.to_s.sum.even?
    end
  end
end
