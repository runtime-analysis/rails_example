class Ledger
  def initialize
    @lines = []
  end

  def debit(amount, memo:)
    @lines << [:debit, amount, memo]
    amount
  end

  def lines
    @lines
  end
end
