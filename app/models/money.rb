class Money
  include Comparable

  attr_reader :cents, :currency

  def self.from_pennies(pennies, currency = "GBP")
    new(pennies, currency)
  end

  def self.zero(currency = "GBP")
    new(0, currency)
  end

  def initialize(cents, currency = "GBP")
    @cents = Integer(cents)
    @currency = currency
  end

  def +(other)
    Money.new(cents + other.cents, currency)
  end

  def -(other)
    Money.new(cents - other.cents, currency)
  end

  def *(factor)
    Money.new((cents * factor).round, currency)
  end

  def <=>(other)
    cents <=> other.cents
  end

  def negative?
    cents.negative?
  end

  def zero?
    cents.zero?
  end

  def to_ledger_s
    format("%.2f %s", cents / 100.0, currency)
  end

  def to_s
    to_ledger_s
  end

  def hash
    [cents, currency].hash
  end

  def eql?(other)
    other.is_a?(Money) && cents == other.cents && currency == other.currency
  end
end
