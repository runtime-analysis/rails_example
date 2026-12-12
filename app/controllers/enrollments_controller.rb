# no-unit-test: a spec here would add calls to the recording, and the counts the docs quote would move
class EnrollmentsController < ApplicationController
  def advance
    enrollment = Enrollment.find(params[:id])
    book = Scheduler.new(enrollment.curriculum).advance(enrollment)
    render plain: book.title
  end
end
