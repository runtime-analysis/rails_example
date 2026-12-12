require "rails_helper"

RSpec.describe "Progress" do
  it "unlocks the next books for an enrollment" do
    curriculum = create(:curriculum, book_count: 3)
    enrollment = create(:enrollment, curriculum: curriculum)

    patch progress_path(enrollment)

    expect(response.body).to eq(curriculum.books.first.title)
    expect(enrollment.unlocks.count).to eq(1)
  end
end
