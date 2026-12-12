class Plan
  RATES = { "standard" => 0.2, "premium" => 0.1, "trial" => 0.0 }.freeze
  FEES = { "standard" => 250, "premium" => 0, "trial" => 0 }.freeze

  attr_reader :name

  def initialize(name)
    @name = name.to_s
  end

  def vat_rate
    RATES.fetch(name, 0.2)
  end

  def monthly_fee
    Money.from_pennies(FEES.fetch(name, 250))
  end

  def ==(other)
    other.is_a?(Plan) && other.name == name
  end
end
