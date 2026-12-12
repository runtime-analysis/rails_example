# no-unit-test: exists only so who_actually_answered can list a class that defines #deliver but never answered
module Mailer
  class Legacy
    def deliver(invoice)
      "legacy: #{invoice.number}"
    end
  end
end
