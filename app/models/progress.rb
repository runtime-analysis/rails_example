class Progress
  attr_reader :book

  def initialize(book, unlocked:)
    @book = book
    @unlocked = unlocked
  end

  def unlocked?
    @unlocked
  end

  def label
    "#{book.title}#{unlocked? ? '' : ' (locked)'}"
  end
end
