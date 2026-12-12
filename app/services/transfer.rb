class Transfer
  def initialize(account, amount, direction: :debit)
    @account = account
    @amount = amount
    @direction = direction
  end

  def call
    Finance::Accounts.new.public_send(@direction, @account, @amount, memo: "transfer")
  end
end
