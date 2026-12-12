require "rails_helper"

RSpec.describe Student do
  it "knows which books it completed" do
    curriculum = create(:curriculum, book_count: 2)
    enrollment = create(:enrollment, curriculum: curriculum)
    enrollment.completions.create!(book: curriculum.books.first)

    expect(enrollment.student.completed?(curriculum.books.first)).to be(true)
    expect(enrollment.student.completed?(curriculum.books.second)).to be(false)
  end
end
