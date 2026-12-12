class LineItem
  PRICES = { "A1" => 1200, "B2" => 800, "C3" => 2500 }.freeze

  attr_reader :sku

  def initialize(sku:)
    @sku = sku
  end

  def unit_cents
    PRICES.fetch(sku)
  end

  def unit_price
    Money.from_pennies(unit_cents)
  end
end
