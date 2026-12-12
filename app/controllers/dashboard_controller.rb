class DashboardController < ApplicationController
  def show
    student = Student.find(params[:student_id])
    enrollment = student.current_enrollment
    progress = enrollment.progress
    summary = Report.new(student.account.id).summary(enrollment.curriculum)
    render plain: (progress.map(&:label) + [summary]).join("\n")
  end
end
