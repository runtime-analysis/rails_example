require "rails_helper"

RSpec.describe Plan do
  it "has a VAT rate and a monthly fee per plan" do
    expect(Plan.new("premium").vat_rate).to eq(0.1)
    expect(Plan.new("standard").monthly_fee).to eq(Money.from_pennies(250))
  end
end
