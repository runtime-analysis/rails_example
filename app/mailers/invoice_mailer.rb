class InvoiceMailer < ApplicationMailer
  def receipt
    @invoice = params[:invoice]
    mail(to: "student@example.com", subject: "Receipt #{@invoice.number}") do |format|
      format.text { render plain: "Thanks for #{@invoice.number}" }
    end
  end
end
