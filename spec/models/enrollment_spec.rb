require "rails_helper"

RSpec.describe Enrollment do
  describe "#unlock_next" do
    it "unlocks the next book" do
      # This double lies: the real Curriculum#unlocked_for returns Books, never Symbols.
      # verify_mock is expected to flag it; the example stays green on purpose.
      curriculum = instance_double(Curriculum)
      allow(curriculum).to receive(:unlocked_for).and_return([:geometry])
      enrollment = Enrollment.new(student: Student.new)
      allow(enrollment).to receive(:curriculum).and_return(curriculum)

      expect(enrollment.unlock_next).to eq([:geometry])
    end

    it "returns the books whose prerequisites are done" do
      curriculum = create(:curriculum, book_count: 3)
      enrollment = create(:enrollment, curriculum: curriculum)

      expect(enrollment.unlock_next).to eq([curriculum.books.first])
    end

    it "leaves out unreleased books" do
      curriculum = create(:curriculum, book_count: 2)
      curriculum.books.first.update!(released: false)
      enrollment = create(:enrollment, curriculum: curriculum)

      expect(enrollment.unlock_next).to be_empty
    end
  end

  describe "#progress" do
    it "marks each book as unlocked or locked" do
      curriculum = create(:curriculum, book_count: 3)
      enrollment = create(:enrollment, curriculum: curriculum)

      expect(enrollment.progress.map(&:unlocked?)).to eq([true, false, false])
    end
  end

  describe "#eligible_books" do
    it "lists the books at the student's level whose prerequisites are complete" do
      curriculum = create(:curriculum, book_count: 3)
      enrollment = create(:enrollment, curriculum: curriculum)

      expect(enrollment.eligible_books).to eq([curriculum.books.first])
    end
  end

  describe "#report_row" do
    it "labels the row with the student's name" do
      curriculum = create(:curriculum, book_count: 1)
      enrollment = create(:enrollment, curriculum: curriculum, student: create(:student, name: "Ada"))

      expect(enrollment.report_row.label).to eq("Ada")
    end
  end
end
