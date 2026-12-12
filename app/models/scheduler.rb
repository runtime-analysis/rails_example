class Scheduler
  attr_reader :curriculum

  def initialize(curriculum)
    @curriculum = curriculum
  end

  def start(enrollment)
    curriculum.first_books.each { |book| book.unlock!(enrollment.student) }
  end

  def advance(enrollment)
    curriculum.next_after(enrollment.current_book).unlock!(enrollment.student)
  end
end
