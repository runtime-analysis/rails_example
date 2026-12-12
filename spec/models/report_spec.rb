require "rails_helper"

RSpec.describe Report do
  let(:account) { create(:account) }

  describe "#csv_rows" do
    it "renders one row per invoice" do
      invoice = create(:invoice, account: account)
      invoice.add_line(item: LineItem.new(sku: "A1"), quantity: 1)
      invoice.save!

      expect(Report.new(account.id).csv_rows).to eq(["#{invoice.number},14.40 GBP"])
    end
  end

  describe "#build" do
    it "lists each invoice total and a footer" do
      invoice = instance_double(Invoice, number: "INV-9", total: Money.from_pennies(1_000))
      allow(account).to receive(:invoices).and_return([invoice])
      allow(Account).to receive(:find).with(account.id).and_return(account)

      expect(Report.new(account.id).build).to start_with("INV-9 10.00 GBP\nGenerated")
    end
  end

  describe "#summary_line" do
    it "names the book and its length" do
      book = create(:book, title: "Geometry", weeks: 12)

      expect(Report.new(account.id).summary_line(book)).to eq("Geometry · 12 weeks")
    end

    it "works for anything with a title and weeks" do
      book = instance_double(Book, title: "Algebra", weeks: 6)

      expect(Report.new(account.id).summary_line(book)).to eq("Algebra · 6 weeks")
    end
  end

  describe "#render" do
    it "lists every book with its author" do
      curriculum = create(:curriculum, book_count: 2)

      expect(Report.new(account.id).render(curriculum).lines.size).to eq(2)
    end
  end

  describe "#summary" do
    it "adds up the final books" do
      curriculum = create(:curriculum, book_count: 3)

      expect(Report.new(account.id).summary(curriculum)).to end_with("8 weeks to finish")
    end
  end
end
