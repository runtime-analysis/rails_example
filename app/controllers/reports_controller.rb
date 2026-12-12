class ReportsController < ApplicationController
  def show
    report = Report.new(params[:account_id])
    render plain: report.public_send("#{params[:kind]}_totals").to_s
  end
end
