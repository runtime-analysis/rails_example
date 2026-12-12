# no-unit-test: exists only so who_actually_answered can list a class that defines #deliver but never answered
class SlackNotifier
  def deliver(invoice)
    "slack: #{invoice.number}"
  end
end
