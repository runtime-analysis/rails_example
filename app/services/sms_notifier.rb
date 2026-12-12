# no-unit-test: exists only so who_actually_answered can list a class that defines #deliver but never answered
class SmsNotifier
  def deliver(invoice)
    "sms: #{invoice.number}"
  end
end
