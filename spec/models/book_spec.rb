require "rails_helper"

RSpec.describe Book do
  it "is unlocked once released" do
    expect(build(:book, released: true)).to be_unlocked
    expect(build(:book, released: false)).not_to be_unlocked
  end

  it "reads its author's name" do
    expect(build(:book, author: build(:author, name: "Euclid")).author_name).to eq("Euclid")
  end
end
