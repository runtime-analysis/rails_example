class Book < ApplicationRecord
  belongs_to :curriculum
  belongs_to :author
  belongs_to :prerequisite, class_name: "Book", optional: true

  def title
    self[:title]
  end

  def weeks
    self[:weeks]
  end

  def chapters
    self[:chapters]
  end

  def price
    Money.from_pennies(price_cents)
  end

  def unlocked?
    released?
  end

  def archived_book?
    archived?
  end

  def author_name
    author.name
  end

  def unlock!(student)
    enrollment = student.current_enrollment
    enrollment.unlock(self)
    self
  end
end
