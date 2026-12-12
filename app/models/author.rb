class Author < ApplicationRecord
  has_many :books, dependent: :destroy

  def name
    self[:name]
  end
end
