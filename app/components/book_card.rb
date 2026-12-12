class BookCard < Phlex::HTML
  def initialize(book)
    @book = book
  end

  def view_template
    article do
      h2 { heading }
      p { length }
    end
  end

  private

  def heading
    "#{@book.title} by #{@book.author_name}"
  end

  def length
    "#{@book.chapters} chapters over #{@book.weeks} weeks"
  end
end
