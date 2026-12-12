class Report
  def initialize(account_id)
    @account = Account.find(account_id)
  end

  def legacy_totals
    totals_for(:legacy)
  end

  def quarterly_totals
    totals_for(:quarter)
  end

  def csv_rows
    rows.map(&:to_csv)
  end

  def rows
    @account.invoices.map { |invoice| Reporting::Row.new(invoice.number, invoice.total) }
  end

  def build
    lines = @account.invoices.map { |invoice| "#{invoice.number} #{invoice.total}" }
    lines << footer_text
    lines.join("\n")
  end

  def summary_line(book)
    "#{book.title} · #{book.weeks} weeks"
  end

  def summary(curriculum)
    curriculum.final_books.map { |book| summary_line(book) }.join(", ") +
      " · #{curriculum.final_books.sum { |book| curriculum.weeks_for(book) }} weeks to finish"
  end

  def render(curriculum)
    curriculum.books.map { |book| "#{book.title} by #{book.author_name}" }.join("\n")
  end

  def footer_text
    "Generated #{Date.current}"
  end

  private

  def totals_for(kind)
    invoices = kind == :quarter ? @account.invoices.where(issued_on: 3.months.ago..) : @account.invoices
    invoices.map(&:total).reduce(Money.zero, :+)
  end
end
