class SubscriptionsController < ApplicationController
  def cancel
    Cancellation.new(Subscription.find(params[:id])).call
    render plain: "cancelled"
  end
end
