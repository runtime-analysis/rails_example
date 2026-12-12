require "rails_helper"

RSpec.describe LineItem do
  it "prices by sku" do
    expect(LineItem.new(sku: "A1").unit_price).to eq(Money.from_pennies(1_200))
  end
end
