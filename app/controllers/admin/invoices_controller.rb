module Admin
  class InvoicesController < ApplicationController
    def destroy
      Invoice.find(params[:id]).void!
      render plain: "voided"
    end
  end
end
