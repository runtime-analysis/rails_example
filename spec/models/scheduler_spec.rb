require "rails_helper"

RSpec.describe Scheduler do
  let(:curriculum) { create(:curriculum, book_count: 3) }
  let(:enrollment) { create(:enrollment, curriculum: curriculum, current_book: curriculum.books.first) }

  it "unlocks the first books to start" do
    Scheduler.new(curriculum).start(enrollment)

    expect(enrollment.unlocks.map(&:book)).to eq(curriculum.books.first(2))
  end

  it "unlocks the book after the current one" do
    Scheduler.new(curriculum).advance(enrollment)

    expect(enrollment.unlocks.map(&:book)).to eq([curriculum.books.second])
  end
end
