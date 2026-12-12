require "rails_helper"

RSpec.describe "Reports" do
  it "renders the quarterly totals" do
    account = create(:account)

    get report_path(account, "quarterly")

    expect(response.body).to eq("0.00 GBP")
  end
end
