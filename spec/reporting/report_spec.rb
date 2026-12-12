require "rails_helper"

RSpec.describe Reporting::Report do
  it "builds one row per enrollment" do
    curriculum = create(:curriculum, book_count: 2)
    create_list(:enrollment, 2, curriculum: curriculum)

    expect(Reporting::Report.new(curriculum).rows.map(&:to_csv)).to all(end_with(",2"))
  end
end
