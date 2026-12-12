class NightlyFeesJob < ApplicationJob
  def perform
    schedule = FeeSchedule.new
    ledger = Ledger.new
    Account.find_each do |account|
      schedule.charge(account)
      ledger.debit(account.plan.monthly_fee, memo: "fees #{account.id}")
    end
  end
end
