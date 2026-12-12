require "rails_helper"

RSpec.describe Curriculum do
  let(:curriculum) { create(:curriculum, book_count: 4) }
  let(:student) { create(:enrollment, curriculum: curriculum).student }

  describe "#unlocked_for" do
    it "returns the released books whose prerequisites the student completed" do
      expect(curriculum.unlocked_for(student)).to eq([curriculum.books.first])
    end

    it "returns the second book once the first is complete" do
      student.current_enrollment.completions.create!(book: curriculum.books.first)

      expect(curriculum.unlocked_for(student)).to eq(curriculum.books.first(2))
    end
  end

  describe "#next_after" do
    it "returns the following book" do
      expect(curriculum.next_after(curriculum.books.first)).to eq(curriculum.books.second)
    end
  end

  describe "#first_books and #final_books" do
    it "returns the two ends of the sequence" do
      expect(curriculum.first_books).to eq(curriculum.books.first(2))
      expect(curriculum.final_books).to eq(curriculum.books.last(2))
    end
  end

  describe "#weeks_for" do
    it "reads the book's length" do
      expect(curriculum.weeks_for(curriculum.books.first)).to eq(4)
    end
  end

  describe "#archived_books" do
    it "lists the archived ones" do
      curriculum.books.last.update!(archived: true)

      expect(curriculum.archived_books).to eq([curriculum.books.last])
    end
  end

  describe "#level_for" do
    it "starts at level one" do
      expect(curriculum.level_for(student)).to eq(1)
    end
  end
end
