require "rails_helper"

RSpec.describe EmailNotifier do
  it "mails a receipt" do
    invoice = create(:invoice)

    expect { EmailNotifier.new.deliver(invoice) }.to change { ActionMailer::Base.deliveries.size }.by(1)
  end
end
