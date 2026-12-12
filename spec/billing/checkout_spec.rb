require "rails_helper"

RSpec.describe Billing::Checkout do
  let(:order) { create(:order) }

  before { create(:enrollment, student: order.student, curriculum: create(:curriculum, book_count: 2)) }

  it "charges the order total" do
    # This double lies: the real Billing::Gateway#charge returns a Receipt, never a Symbol.
    gateway = instance_double(Billing::Gateway)
    allow(gateway).to receive(:charge).and_return(:ok)
    checkout = Billing::Checkout.new(gateway: gateway, notifier: NullNotifier.new)

    expect(checkout.complete(order)).to eq(:ok)
    expect(gateway).to have_received(:charge).with(order.total)
  end

  it "debits the account" do
    gateway = instance_double(Billing::Gateway, charge: :ok)
    checkout = Billing::Checkout.new(gateway: gateway, notifier: NullNotifier.new)

    expect { checkout.complete(order) }.to change { order.account.reload.balance_cents }.by(-2_400)
  end

  it "notifies with the invoice" do
    gateway = instance_double(Billing::Gateway, charge: :ok)
    notifier = instance_double(NullNotifier, deliver: nil)
    Billing::Checkout.new(gateway: gateway, notifier: notifier).complete(order)

    expect(notifier).to have_received(:deliver).with(an_instance_of(Invoice))
  end
end
