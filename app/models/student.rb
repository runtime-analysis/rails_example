class Student < ApplicationRecord
  has_many :enrollments, dependent: :destroy
  has_one :account, dependent: :destroy
  has_many :orders, dependent: :destroy

  def name
    self[:name]
  end

  def current_enrollment
    enrollments.where(state: "active").order(:created_at).last
  end

  def completed?(book)
    enrollments.any? { |enrollment| enrollment.completed?(book) }
  end
end
