class Curriculum < ApplicationRecord
  BOOKS_PER_LEVEL = 5

  has_many :books, -> { order(:position) }, dependent: :destroy, inverse_of: :curriculum
  has_many :enrollments, dependent: :destroy

  def self.for(student)
    student.current_enrollment.curriculum
  end

  def name
    self[:name]
  end

  def unlocked_for(student)
    eligible(student)
  end

  def next_after(book)
    ordered = books.to_a
    index = ordered.index(book)
    ordered[index + 1] if index
  end

  def first_books
    books.to_a.first(2)
  end

  def final_books
    books.to_a.last(2)
  end

  def weeks_for(book)
    book.weeks
  end

  def archived_books
    books.select(&:archived_book?)
  end

  def level_for(student)
    completed = books.count { |book| student.completed?(book) }
    1 + (completed / BOOKS_PER_LEVEL)
  end

  def books_at(level)
    books.select { |book| book.level == level }
  end

  def archived?(book)
    book.archived_book?
  end

  def prerequisites(book)
    [book.prerequisite].compact
  end

  def unlock_paid_books(student)
    first_books.each { |book| book.unlock!(student) }
  end

  private

  def eligible(student)
    books.select do |book|
      book.unlocked? && prerequisites(book).all? { |prerequisite| student.completed?(prerequisite) }
    end
  end
end
