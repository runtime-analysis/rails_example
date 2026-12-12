require "rails_helper"

RSpec.describe SettlementReport do
  it "says for each of the account's invoices whether the bank has settled it" do
    account = create(:account)
    create_list(:invoice, 6, account: account)

    lines = SettlementReport.new(account).lines

    expect(lines.size).to eq(6)
    expect(lines).to all(match(/\AINV-\d+ (settled|open)\z/))
  end
end
