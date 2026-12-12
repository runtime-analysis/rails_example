class FeeSchedule
  def charge(account)
    fee = account.plan.monthly_fee
    return if fee.zero?

    accounts.debit(account, fee, memo: "fee")
  end

  private

  def accounts
    Finance::Accounts.new
  end
end
