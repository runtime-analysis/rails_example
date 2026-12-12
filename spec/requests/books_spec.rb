require "rails_helper"

RSpec.describe "Books" do
  it "shows a book's card" do
    book = create(:book, title: "Fractions", chapters: 6, weeks: 3)

    get book_path(book)

    expect(response.body).to include("<h2>Fractions by #{book.author_name}</h2>", "<p>6 chapters over 3 weeks</p>")
  end
end
