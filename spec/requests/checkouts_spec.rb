require "rails_helper"

RSpec.describe "Checkouts" do
  it "charges an order and emails a receipt" do
    order = create(:order)
    create(:enrollment, student: order.student, curriculum: create(:curriculum, book_count: 2))
    receipt = Billing::Receipt.new(id: "rc_test", amount: order.total, paid: true)
    allow(Billing::Gateway).to receive(:new).and_return(instance_double(Billing::Gateway, charge: receipt))

    expect { post checkouts_path, params: { order_id: order.id } }.to change { ActionMailer::Base.deliveries.size }.by(1)

    expect(response.body).to end_with("paid")
  end
end
