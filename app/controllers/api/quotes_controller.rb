module Api
  class QuotesController < ApplicationController
    def show
      invoice = Invoice.find(params[:invoice_id])
      render plain: Billing::Proration.for(invoice).amount.to_s
    end
  end
end
