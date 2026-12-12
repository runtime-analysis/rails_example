require "rails_helper"

RSpec.describe "Student dashboard" do
  it "shows progress and a summary" do
    curriculum = create(:curriculum, book_count: 3)
    enrollment = create(:enrollment, curriculum: curriculum)
    create(:account, student: enrollment.student)

    get dashboard_path(enrollment.student)

    expect(response.body).to include("(locked)").and include("weeks to finish")
  end
end
