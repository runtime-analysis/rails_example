class Enrollment < ApplicationRecord
  belongs_to :student
  belongs_to :curriculum
  belongs_to :current_book, class_name: "Book", optional: true
  has_many :completions, dependent: :destroy
  has_many :unlocks, dependent: :destroy

  after_commit :warm_billing_cache, on: :create

  def unlock_next
    curriculum.unlocked_for(student)
  end

  def unlock(book)
    unlocks.find_or_create_by!(book: book)
  end

  def progress
    curriculum.books.map do |book|
      Progress.new(book, unlocked: curriculum.unlocked_for(student).include?(book))
    end
  end

  def eligible_books
    level = curriculum.level_for(student)
    curriculum.books_at(level)
              .reject { |book| curriculum.archived?(book) }
              .select { |book| curriculum.prerequisites(book).all? { |prerequisite| completed_books.include?(prerequisite) } }
  end

  def completed_books
    completions.map(&:book).to_set
  end

  def completed?(book)
    completions.any? { |completion| completion.book_id == book.id }
  end

  def complete!
    update!(state: "completed")
  end

  def finished?
    state == "completed"
  end

  def withdraw
    update!(state: "withdrawn", withdrawn_at: Time.current)
  end

  def report_row
    Reporting::Row.new(student.name, progress)
  end

  private

  def warm_billing_cache
    Billing::RateCache.warm(student)
  end
end
