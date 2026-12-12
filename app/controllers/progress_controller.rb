class ProgressController < ApplicationController
  def update
    enrollment = Enrollment.find(params[:id])
    unlocked = enrollment.unlock_next.select(&:unlocked?)
    unlocked.each { |book| enrollment.unlock(book) }
    render plain: unlocked.map(&:title).join("\n")
  end
end
